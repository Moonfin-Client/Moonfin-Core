import 'dart:async';
import 'dart:collection';
import 'dart:developer' as developer;
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import 'media_server_client_factory.dart';
import 'moonbase_client_log_api.dart';
import 'plugin_sync_service.dart';
import 'run_log_file.dart';

enum LogLevel { debug, info, warning, error }

enum LogCategory {
  general,
  media,
  seerr,
  network,
  auth,
  playback,
  sync,
  artwork,
}

extension LogLevelLabel on LogLevel {
  String get label => switch (this) {
    LogLevel.debug => 'DEBUG',
    LogLevel.info => 'INFO',
    LogLevel.warning => 'WARN',
    LogLevel.error => 'ERROR',
  };
}

extension LogCategoryLabel on LogCategory {
  String get label => switch (this) {
    LogCategory.general => 'general',
    LogCategory.media => 'media',
    LogCategory.seerr => 'seerr',
    LogCategory.network => 'network',
    LogCategory.auth => 'auth',
    LogCategory.playback => 'playback',
    LogCategory.sync => 'sync',
    LogCategory.artwork => 'artwork',
  };
}

@immutable
class LogEntry {
  final DateTime time;
  final LogLevel level;
  final LogCategory category;
  final String message;
  final String? error;

  const LogEntry({
    required this.time,
    required this.level,
    required this.category,
    required this.message,
    this.error,
  });

  String format() {
    final ts = time.toIso8601String();
    final base = '$ts ${level.label.padRight(5)} [${category.label}] $message';
    return error == null ? base : '$base\n    └─ $error';
  }
}

class LogService extends ChangeNotifier {
  LogService(this._prefs, this._clientFactory, this._deviceInfo) {
    _prefs.addListener(_onPrefsChanged);
    _syncFromPreferences();
  }

  static const int _maxEntries = 2000;

  // Stops at the path so the endpoint stays readable. Only the host is
  // private, and a report of bare hosts cannot say which call misbehaved.
  static final _redactRegex = RegExp(
    r'''((?:https?|wss?)://)[^\s/<>"',;()\]}]+''',
    caseSensitive: false,
  );

  static final _hostLookupRegex = RegExp(
    r'''((?:Failed host lookup|Unable to resolve host):? ['"])[^'"]+''',
    caseSensitive: false,
  );

  // A value that is itself a URL is left to the URL rule above, so an error
  // like "Invalid statusCode: 500, uri = ..." keeps its path.
  static final _genericErrorRedactRegex = RegExp(
    r'''\b(host(?:name)?|address|ip|server|url|uri|domain|origin)'''
    r'''(\s*"?\s*[:=]\s*"?\s*)(?![a-z][a-z0-9+.-]*://)'''
    r'''([^\s,;()<>"{}\[\]']*[.0-9][^\s,;()<>"{}\[\]']*)("?)''',
    caseSensitive: false,
  );

  // The host redaction above stops at the path, so a URL keeps the credential
  // in its query, and these reports get pasted into public issues. The name is
  // kept and only the value goes, since knowing auth was present still reads.
  // A hyphenated name like X-Emby-Token is covered by the bare token branch.
  // Emby Connect signs in with rawpw and nameOrEmail in the query, and the
  // email pass misses an address whose @ is written %40.
  static final _credentialRegex = RegExp(
    r"""\b(api[_-]?key|access[_-]?token|auth[_-]?token|refresh[_-]?token|"""
    r"""authorization|token|password|passwd|pass|pwd|rawpw|nameoremail|"""
    r"""client[_-]?secret|secret|signature|sig)"""
    r"""(\s*[:=]\s*"?)"""
    r"""((?:(?:Bearer|Basic|MediaBrowser)\s+)?[^\s&"',;<>{}\[\]]+)""",
    caseSensitive: false,
  );

  // Silo signs its stream addresses with one of these, some in the path.
  static final _jwtRegex = RegExp(r'\beyJ[\w-]+\.[\w-]+\.[\w-]+');

  // A real address ends in a letters-only domain, so a display mode like
  // 1920x1080@23.976 stays.
  static final _emailRegex = RegExp(
    r'[\w.+-]+@[\w-]+(?:\.[\w-]+)*\.[A-Za-z]{2,}\b',
  );

  // The folder after home is the account name, often the person's own. Server
  // user IDs in paths like /Users/<id>/Items aren't names, so they stay.
  static final _homeDirRegex = RegExp(
    r'(/home/|/Users/|\\Users\\)(?![0-9a-fA-F]{32}\b|[0-9a-fA-F-]{36}\b)[^/\\\s]+',
  );

  // An AV1 codec string carries four dotted numbers after its level, so a
  // match can't start right after a dot.
  static final _ipv4Regex = RegExp(
    r'(?<![.\w])(?:\d{1,3}\.){3}\d{1,3}\b',
  );

  static final _ipv6Regex = RegExp(
    r'(?<![:.\w])(?:'
    r'(?:[A-Fa-f0-9]{1,4}:){7}[A-Fa-f0-9]{1,4}'
    r'|[A-Fa-f0-9:]*::[A-Fa-f0-9:]*'
    r')(?![:.\w])',
  );

  final UserPreferences _prefs;
  final MediaServerClientFactory _clientFactory;
  final DeviceInfo _deviceInfo;

  final Queue<LogEntry> _entries = Queue<LogEntry>();

  RunLogFile? _saved;
  List<String> _lastRun = const [];

  bool _enabled = false;

  bool get isEnabled => _enabled;

  List<LogEntry> get entries => List.unmodifiable(_entries);

  int get entryCount => _entries.length;

  /// Takes what the last run left in [folder] into the report, and saves this
  /// run's entries there for the next one.
  Future<void> saveIn(Directory folder) async {
    final saved = RunLogFile(File('${folder.path}/run.log'));
    _lastRun = await saved.takeLastRun();
    for (final entry in _entries) {
      saved.add(entry.format());
    }
    _saved = saved;
  }

  void _onPrefsChanged() => _syncFromPreferences();

  void _syncFromPreferences() {
    final enabled = _prefs.get(UserPreferences.diagnosticLoggingEnabled);
    if (enabled == _enabled) return;
    _enabled = enabled;
    if (enabled) {
      ServerLog.sink = _onServerLog;
      log(
        LogCategory.general,
        'Diagnostic logging enabled (${_deviceInfo.appName} '
        '${_deviceInfo.appVersion})',
        level: LogLevel.info,
      );
    } else {
      ServerLog.sink = null;
    }
    notifyListeners();
  }

  void _onServerLog(
    String category,
    ServerLogLevel level,
    String message, {
    Object? error,
  }) {
    log(
      _categoryFromName(category),
      message,
      level: _levelFromServer(level),
      error: error,
    );
  }

  /// Records a log entry. No-op when logging is disabled.
  void log(
    LogCategory category,
    String message, {
    LogLevel level = LogLevel.debug,
    Object? error,
  }) {
    assert(() {
      developer.log(
        message,
        name: 'moonfin.${category.label}',
        level: _devLevel(level),
        error: error,
      );
      // developer.log only reaches the VM service, so a device investigation
      // over adb never saw any of this. debugPrint is the one sink that lands
      // in logcat, and a debug build is where those investigations happen.
      //
      // Not everything, though. Mirroring every entry put a line in logcat for
      // each HTTP request and response, which is most of the volume and enough
      // to make a modest box feel sluggish. Playback and media are the
      // categories a device investigation actually reads; everything else has
      // to be worth an operator's attention to earn a line.
      if (level != LogLevel.debug ||
          category == LogCategory.playback ||
          category == LogCategory.media) {
        debugPrint('[${category.label}] ${level.label} $message');
        if (error != null) debugPrint('    └─ $error');
      }
      return true;
    }());

    if (!_enabled) return;

    _append(
      LogEntry(
        time: DateTime.now(),
        level: level,
        category: category,
        message: redact(message),
        error: error != null ? redact(error.toString()) : null,
      ),
    );
  }

  void _append(LogEntry entry) {
    _entries.addLast(entry);
    while (_entries.length > _maxEntries) {
      _entries.removeFirst();
    }
    _saved?.add(entry.format());
    notifyListeners();
  }

  /// Records an uncaught error. Unlike [log] this ignores the diagnostic
  /// logging toggle, which is off by default and too late to turn on once
  /// the crash it would have explained has already happened.
  void logCrash(String message, Object error) {
    _append(
      LogEntry(
        time: DateTime.now(),
        level: LogLevel.error,
        category: LogCategory.general,
        message: redact(message),
        error: redact(error.toString()),
      ),
    );
  }

  void media(String message, {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.media, message, level: level, error: error);

  void seerr(String message, {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.seerr, message, level: level, error: error);

  void network(String message,
          {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.network, message, level: level, error: error);

  void auth(String message, {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.auth, message, level: level, error: error);

  void playback(String message,
          {LogLevel level = LogLevel.debug, Object? error}) =>
      log(LogCategory.playback, message, level: level, error: error);

  void clear() {
    _entries.clear();
    _lastRun = const [];
    _saved?.clear();
    notifyListeners();
  }

  /// [maxEntries] bounds the report to that many of the newest entries, and as
  /// many of the last run's lines.
  String exportText({int? maxEntries}) {
    int startOf(int length) =>
        maxEntries == null ? 0 : math.max(0, length - maxEntries);
    final start = startOf(_entries.length);
    final buffer = StringBuffer()
      ..writeln('Moonfin diagnostic report')
      ..writeln('Generated: ${DateTime.now().toIso8601String()}')
      ..writeln('App: ${_deviceInfo.appName} ${_deviceInfo.appVersion}')
      ..writeln('Device: ${_deviceInfo.name} (${_deviceInfo.id})')
      ..writeln('Entries: ${_entries.length - start}')
      ..writeln('Platform: ${defaultTargetPlatform.name}');
    final arch = PlatformDetection.cpuArch;
    if (arch != null) buffer.writeln('Architecture: $arch');
    final renderer = PlatformDetection.renderer;
    if (renderer != null) buffer.writeln('Renderer: $renderer');
    final uptime = PlatformDetection.systemUptime;
    if (uptime != null) {
      buffer.writeln(
        'System uptime: ${uptime.inDays}d ${uptime.inHours.remainder(24)}h '
        '${uptime.inMinutes.remainder(60)}m (${uptime.inMilliseconds} ms)',
      );
    }
    buffer.writeln('=' * 60);
    for (final entry in _entries.skip(start)) {
      buffer.writeln(entry.format());
    }
    final lastRun = _lastRun.sublist(startOf(_lastRun.length));
    if (lastRun.isNotEmpty) {
      buffer
        ..writeln('=' * 60)
        ..writeln('The last ${lastRun.length} lines of the previous run:')
        ..writeln(lastRun.join('\n'));
    }
    return buffer.toString();
  }

  /// Whether the active server will take a report right now. Jellyfin has an
  /// endpoint for this, the others only get one from Moonbase.
  bool get canUploadToServer {
    try {
      return _acceptsReports(_clientFactory.getActiveClient());
    } on StateError {
      return false;
    }
  }

  bool _acceptsReports(MediaServerClient client) {
    if (clientLogApiOf(client) == null) return false;
    if (client.features.supportsClientLog) return true;
    // Tests and background isolates never register the sync service, and the
    // ping never runs there, so treat it as allowed.
    if (!GetIt.instance.isRegistered<PluginSyncService>()) return true;
    return GetIt.instance<PluginSyncService>().clientLogSupported;
  }

  /// Why [canUploadToServer] is false, worded for the diagnostics screen.
  String get uploadUnavailableReason {
    final MediaServerClient client;
    try {
      client = _clientFactory.getActiveClient();
    } on StateError {
      return 'Sign in to a server to send reports.';
    }
    return switch (client.serverType) {
      ServerType.emby =>
        'This Emby server needs the Moonfin plugin, with client log upload '
            'turned on.',
      ServerType.plex || ServerType.silo =>
        'This server needs Moonbase, with client log upload turned on.',
      _ => 'The active server does not support report uploads.',
    };
  }

  /// Uploads the current report to the active server.
  ///
  /// Returns the server-assigned file name on success. Throws [StateError] if
  /// no server is active or the server will not take a report.
  Future<String?> uploadToServer() async {
    final MediaServerClient client;
    try {
      client = _clientFactory.getActiveClient();
    } on StateError {
      throw StateError('No active server to send the report to.');
    }
    final api = clientLogApiOf(client);
    if (api == null || !_acceptsReports(client)) {
      throw StateError(uploadUnavailableReason);
    }
    log(
      LogCategory.general,
      'Uploading diagnostic report (${_entries.length} entries) to '
      '${client.baseUrl}',
      level: LogLevel.info,
    );
    final fileName = await api.uploadDocument(exportText());
    log(
      LogCategory.general,
      'Diagnostic report uploaded: ${fileName ?? '(unnamed)'}',
      level: LogLevel.info,
    );
    return fileName;
  }

  @override
  void dispose() {
    _prefs.removeListener(_onPrefsChanged);
    if (identical(ServerLog.sink, _onServerLog)) {
      ServerLog.sink = null;
    }
    super.dispose();
  }

  static LogCategory _categoryFromName(String name) {
    for (final c in LogCategory.values) {
      if (c.label == name) return c;
    }
    return LogCategory.general;
  }

  static LogLevel _levelFromServer(ServerLogLevel level) => switch (level) {
    ServerLogLevel.debug => LogLevel.debug,
    ServerLogLevel.info => LogLevel.info,
    ServerLogLevel.warning => LogLevel.warning,
    ServerLogLevel.error => LogLevel.error,
  };

  static int _devLevel(LogLevel level) => switch (level) {
    LogLevel.debug => 500,
    LogLevel.info => 800,
    LogLevel.warning => 900,
    LogLevel.error => 1000,
  };

  String redact(String text) {
    var result = text;

    final lower = result.toLowerCase();
    if (lower.contains('host') ||
        lower.contains('address') ||
        lower.contains('ip') ||
        lower.contains('server') ||
        lower.contains('url') ||
        lower.contains('uri') ||
        lower.contains('domain') ||
        lower.contains('origin')) {
      result = result.replaceAllMapped(_genericErrorRedactRegex, (match) {
        return '${match.group(1)}${match.group(2)}[REDACTED]${match.group(4)}';
      });

      if (lower.contains('host')) {
        result = result.replaceAllMapped(_hostLookupRegex, (match) {
          return "${match.group(1)}[REDACTED]";
        });
      }
    }

    if (lower.contains('://')) {
      result = result.replaceAllMapped(_redactRegex, (match) {
        return '${match.group(1)}[REDACTED]';
      });
    }

    if (lower.contains('key') ||
        lower.contains('token') ||
        lower.contains('auth') ||
        lower.contains('pass') ||
        lower.contains('pwd') ||
        lower.contains('secret') ||
        lower.contains('sig')) {
      result = result.replaceAllMapped(_credentialRegex, (match) {
        return '${match.group(1)}${match.group(2)}[REDACTED]';
      });
    }

    if (result.contains('eyJ')) {
      result = result.replaceAll(_jwtRegex, '[REDACTED]');
    }

    if (result.contains('@')) {
      result = result.replaceAll(_emailRegex, '[REDACTED]');
    }

    if (lower.contains('home/') || lower.contains('users')) {
      result = result.replaceAllMapped(_homeDirRegex, (match) {
        return '${match.group(1)}[REDACTED]';
      });
    }

    // catch any ipv4's
    if (result.contains('.')) {
      result = result.replaceAll(_ipv4Regex, '[REDACTED]');
    }
    // catch any ipv6's
    if (result.contains(':')) {
      result = result.replaceAll(_ipv6Regex, '[REDACTED]');
    }

    return result;
  }
}
