import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/aggregated_item.dart';
import '../../l10n/app_localizations.dart';
import '../../playback/subtitle_formats.dart';
import '../../preference/user_preferences.dart';
import '../../util/language_codes.dart';
import '../../util/language_matching.dart';
import '../../util/platform_detection.dart';
import '../../util/remote_subtitle_labels.dart';
import '../../util/subtitle_appearance_schedule.dart';
import '../../util/subtitle_fingerprint.dart';
import 'progress_snack_bar.dart';
import 'track_selector_dialog.dart';

/// File extensions the picker offers; the server decides what it can parse.
const List<String> kSubtitleUploadExtensions = [
  'srt',
  'ass',
  'ssa',
  'vtt',
  'smi',
];

/// The largest subtitle file the flow reads and uploads. Subtitle files are a
/// few hundred kilobytes at most; the limit keeps an accidentally picked video
/// out of memory (the upload also base64-encodes the bytes).
const int kSubtitleUploadMaxBytes = 5 * 1024 * 1024;

/// The extensions handed to the picker: each one in every upper/lower case
/// spelling (`srt`, `Srt`, `sRt`, ... `SRT`), because the Linux file chooser
/// matches them literally and would hide `Movie.sRt`.
List<String> subtitleUploadPickerExtensions() {
  final result = <String>{};
  for (final extension in kSubtitleUploadExtensions) {
    for (var mask = 0; mask < 1 << extension.length; mask++) {
      final buffer = StringBuffer();
      for (var i = 0; i < extension.length; i++) {
        buffer.write(
          mask & (1 << i) != 0 ? extension[i].toUpperCase() : extension[i],
        );
      }
      result.add(buffer.toString());
    }
  }
  return result.toList();
}

/// The extensions as shown to the viewer: `.srt, .ass, .ssa, .vtt, .smi`.
String subtitleUploadExtensionsLabel() =>
    kSubtitleUploadExtensions.map((e) => '.$e').join(', ');

/// Whether a picked file's [extension] (with or without a leading dot, any
/// case) is one of [kSubtitleUploadExtensions].
bool isSupportedSubtitleExtension(String? extension) {
  var lower = (extension ?? '').trim().toLowerCase();
  if (lower.startsWith('.')) lower = lower.substring(1);
  return kSubtitleUploadExtensions.contains(lower);
}

/// Whether the picker must be opened unfiltered. Android and iOS map the
/// extensions to MIME types or UTIs the system often does not know, which
/// greys the subtitle files out, so the extension is checked after picking.
bool subtitlePickerNeedsUnfilteredType() =>
    PlatformDetection.isAndroid || PlatformDetection.isIOS;

/// The upload `Format` for a picked file's [extension]: lower case, and `srt`
/// when it is not one the picker offers.
String subtitleUploadFormat(String? extension) {
  final lower = (extension ?? '').toLowerCase();
  return kSubtitleUploadExtensions.contains(lower) ? lower : 'srt';
}

/// The extension to request an existing external subtitle [stream] with: the
/// one of its file [Path], because Jellyfin returns the original bytes for it.
/// Codec names (`subrip`, `sami`, `webvtt`) are not valid there, and
/// [canonicalSubtitleCodec] maps ssa to ass, which changes the content, so it is
/// only the fallback when the stream has no usable path.
String subtitleStreamFetchFormat(Map<String, dynamic> stream) {
  final path = stream['Path'];
  if (path is String) {
    final name = path.split(RegExp(r'[\\/]')).last;
    final dot = name.lastIndexOf('.');
    if (dot > 0 && dot < name.length - 1) {
      return name.substring(dot + 1).toLowerCase();
    }
  }
  return canonicalSubtitleCodec(stream['Codec'] as String?);
}

/// The subtitle language the upload list starts on: the viewer's preferred
/// subtitle language, else the language the app is shown in
/// ([appLanguage]), else English. Each is tried in turn, so one the language
/// list does not know falls through to the next.
String pickUploadSubtitleLanguage({
  required String preferred,
  required String appLanguage,
}) {
  for (final candidate in [preferred, appLanguage]) {
    if (candidate.isEmpty) continue;
    final code = toIso3Language(normalizeLanguage(candidate));
    if (kIso6392Languages.containsKey(code)) return code;
  }
  return 'eng';
}

/// [pickUploadSubtitleLanguage] for the viewer's preference and the locale the
/// app is shown in.
String defaultUploadSubtitleLanguage(BuildContext context) =>
    pickUploadSubtitleLanguage(
      preferred: GetIt.instance<UserPreferences>().get(
        UserPreferences.defaultSubtitleLanguage,
      ),
      appLanguage: Localizations.localeOf(context).languageCode,
    );

/// Whether [itemsApi] is for a server that takes uploaded subtitle files.
///
/// Not offered on TV: the action opens a file picker, which a remote cannot
/// use to browse a device.
bool supportsSubtitleUpload(ItemsApi itemsApi) =>
    itemsApi is SubtitleUploadApi && !PlatformDetection.isTV;

/// Languages for the upload list: the default first, then the app's usual order.
List<MapEntry<String, String>> subtitleUploadLanguages(String first) {
  return [
    MapEntry(first, kIso6392Languages[first] ?? first),
    ...kIso6392Languages.entries.where((entry) => entry.key != first),
  ];
}

/// What is wrong with a picked file, if anything.
enum SubtitleFileProblem { none, unsupportedType, empty, tooLarge }

/// Checks a picked file by its [extension] and [size] alone, so nothing is
/// read for a file that cannot be used.
SubtitleFileProblem subtitleFileProblem(String? extension, int size) {
  if (!isSupportedSubtitleExtension(extension)) {
    return SubtitleFileProblem.unsupportedType;
  }
  if (size <= 0) return SubtitleFileProblem.empty;
  if (size > kSubtitleUploadMaxBytes) return SubtitleFileProblem.tooLarge;
  return SubtitleFileProblem.none;
}

/// Thrown by [readSubtitleBytes] when the stream holds more than the limit.
class SubtitleFileTooLarge implements Exception {
  const SubtitleFileTooLarge();
}

/// Reads [stream] into memory, giving up with [SubtitleFileTooLarge] as soon
/// as more than [maxBytes] have arrived (the size the picker reports can be
/// wrong).
Future<Uint8List> readSubtitleBytes(
  Stream<List<int>> stream, {
  int maxBytes = kSubtitleUploadMaxBytes,
}) async {
  final builder = BytesBuilder(copy: false);
  await for (final chunk in stream) {
    builder.add(chunk);
    if (builder.length > maxBytes) throw const SubtitleFileTooLarge();
  }
  return builder.takeBytes();
}

final RegExp _guid = RegExp(
  r'^[0-9a-fA-F]{8}-?[0-9a-fA-F]{4}-?[0-9a-fA-F]{4}-?[0-9a-fA-F]{4}-?[0-9a-fA-F]{12}$',
);

String _plainId(String id) => id.replaceAll('-', '').toLowerCase();

/// The item an upload is sent to. In Jellyfin a version of a video other than
/// the default is an item of its own whose id is the media source id, and the
/// upload route takes an item id only, so the selected version's source id is
/// the target when it names another item; otherwise [itemId].
String subtitleUploadTargetId(String itemId, String? mediaSourceId) {
  final source = mediaSourceId ?? '';
  if (_guid.hasMatch(source) && _plainId(source) != _plainId(itemId)) {
    return source;
  }
  return itemId;
}

/// Whether playback is still on the item and media source an upload started
/// for. A missing or empty media source id counts as the same as another one.
bool subtitleTargetUnchanged({
  required String itemId,
  required String? mediaSourceId,
  required String? currentItemId,
  required String? currentMediaSourceId,
}) =>
    itemId == currentItemId &&
    (mediaSourceId ?? '') == (currentMediaSourceId ?? '');

/// The name of the external subtitle of [item] whose text is the same as
/// [bytes], or null when there is none.
///
/// Each external stream in [streams] is fetched from the server in its own
/// format and compared by [subtitleFingerprint], so a copy saved with other
/// line endings, a byte order mark or another encoding still counts. A stream
/// that cannot be fetched is skipped, and the scan stops after [budget] in
/// total: the check never blocks an upload.
Future<String?> findDuplicateSubtitle({
  required SubtitleUploadApi api,
  required String itemId,
  required String mediaSourceId,
  required List<Map<String, dynamic>> streams,
  required Uint8List bytes,
  required String unknownName,
  Duration budget = const Duration(seconds: 10),
}) async {
  final wanted = subtitleFingerprint(bytes);
  final clock = Stopwatch()..start();
  for (final stream in streams) {
    final remaining = budget - clock.elapsed;
    if (remaining <= Duration.zero) break;
    final index = stream['Index'];
    if (stream['Type'] != 'Subtitle' ||
        stream['IsExternal'] != true ||
        index is! int) {
      continue;
    }
    try {
      final existing = await api
          .fetchSubtitleFile(
            itemId,
            mediaSourceId: mediaSourceId,
            streamIndex: index,
            format: subtitleStreamFetchFormat(stream),
          )
          .timeout(remaining);
      if (existing.isNotEmpty && subtitleFingerprint(existing) == wanted) {
        return stream['DisplayTitle'] as String? ??
            stream['Title'] as String? ??
            stream['Language'] as String? ??
            unknownName;
      }
    } catch (error) {
      debugPrint('Subtitle duplicate check skipped stream $index: $error');
    }
  }
  return null;
}

/// How an upload ended, once the file was sent.
class SubtitleUploadResult {
  const SubtitleUploadResult({this.stream, this.refreshError});

  /// The new subtitle stream, once the server listed it.
  final Map<String, dynamic>? stream;

  /// Set when the stream did not show up because every lookup of the item
  /// failed, with the last error.
  final Object? refreshError;
}

/// Uploads in progress in this app, by server and item, so a second one for the
/// same item cannot start while one is still running.
final Set<String> _uploadsInFlight = <String>{};

/// Picks a subtitle file, asks for its language and attaches it to [item].
///
/// Returns null when the viewer backs out or the upload fails (a message has
/// been shown either way). Otherwise returns a [SubtitleUploadResult]: the new
/// subtitle stream once the server lists it, or none when it has not shown up
/// yet; the caller selects it and refreshes whatever it displays.
///
/// [existingStreams] are the item's subtitle streams in the media source
/// [mediaSourceId]; when one of the external ones has the same text as the
/// picked file the viewer is asked whether to upload anyway. The file goes to
/// the item of that media source, so a version other than the default gets it.
///
/// [awaitNewStream] waits for the stream to appear and is told by the caller
/// how, since each screen refreshes the item its own way; it fills the given
/// [SubtitlePollOutcome]. [wrapDialog] lets the player keep its controls from
/// hiding while a dialog is open.
Future<SubtitleUploadResult?> uploadSubtitleFromFile(
  BuildContext context, {
  required MediaServerClient client,
  required AggregatedItem item,
  required Future<Map<String, dynamic>?> Function(SubtitlePollOutcome outcome)
  awaitNewStream,
  List<Map<String, dynamic>> existingStreams = const [],
  String? mediaSourceId,
  bool useRootNavigator = true,
  Future<int?> Function(Future<int?> Function() open)? wrapDialog,
}) async {
  final api = client.itemsApi;
  if (api is! SubtitleUploadApi) return null;
  final uploader = api as SubtitleUploadApi;
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);

  final sourceId =
      mediaSourceId ?? item.mediaSources.firstOrNull?['Id']?.toString();
  final targetId = subtitleUploadTargetId(item.id, sourceId);
  final key = '${item.serverId}|$targetId';
  if (!_uploadsInFlight.add(key)) {
    trySnackBar(messenger, SnackBar(content: Text(l10n.subtitleUploadBusy)));
    return null;
  }
  try {
    return await _pickAndUpload(
      context,
      uploader: uploader,
      messenger: messenger,
      l10n: l10n,
      item: item,
      targetId: targetId,
      sourceId: sourceId ?? item.id,
      awaitNewStream: awaitNewStream,
      existingStreams: existingStreams,
      useRootNavigator: useRootNavigator,
      wrapDialog: wrapDialog,
    );
  } finally {
    _uploadsInFlight.remove(key);
  }
}

Future<SubtitleUploadResult?> _pickAndUpload(
  BuildContext context, {
  required SubtitleUploadApi uploader,
  required ScaffoldMessengerState messenger,
  required AppLocalizations l10n,
  required AggregatedItem item,
  required String targetId,
  required String sourceId,
  required Future<Map<String, dynamic>?> Function(SubtitlePollOutcome outcome)
  awaitNewStream,
  required List<Map<String, dynamic>> existingStreams,
  required bool useRootNavigator,
  required Future<int?> Function(Future<int?> Function() open)? wrapDialog,
}) async {
  Future<int?> dialog(Future<int?> Function() open) =>
      wrapDialog != null ? wrapDialog(open) : open();

  // No data: a file is never loaded whole before its type and size are known.
  final picked = await FilePicker.pickFiles(
    dialogTitle: l10n.subtitleUploadPickerTitle(
      subtitleUploadExtensionsLabel(),
    ),
    lockParentWindow: true,
    type: subtitlePickerNeedsUnfilteredType() ? FileType.any : FileType.custom,
    allowedExtensions: subtitlePickerNeedsUnfilteredType()
        ? null
        : subtitleUploadPickerExtensions(),
    withData: false,
    withReadStream: true,
  );
  if (picked == null || picked.files.isEmpty || !context.mounted) return null;

  final file = picked.files.first;
  final problem = subtitleFileProblem(file.extension, file.size);
  if (problem != SubtitleFileProblem.none) {
    trySnackBar(
      messenger,
      SnackBar(
        content: Text(switch (problem) {
          SubtitleFileProblem.unsupportedType => l10n
              .subtitleUploadUnsupportedType(
                (file.extension ?? '').isEmpty ? '?' : '.${file.extension}',
                subtitleUploadExtensionsLabel(),
              ),
          SubtitleFileProblem.tooLarge => l10n.subtitleUploadTooLarge(
            '${kSubtitleUploadMaxBytes ~/ (1024 * 1024)}',
          ),
          _ => l10n.subtitleUploadUnreadable,
        }),
      ),
    );
    return null;
  }
  final stream = file.readStream;
  Uint8List bytes;
  try {
    if (stream == null) throw StateError('no read stream');
    bytes = await readSubtitleBytes(stream);
  } on SubtitleFileTooLarge {
    trySnackBar(
      messenger,
      SnackBar(
        content: Text(
          l10n.subtitleUploadTooLarge(
            '${kSubtitleUploadMaxBytes ~/ (1024 * 1024)}',
          ),
        ),
      ),
    );
    return null;
  } catch (_) {
    trySnackBar(
      messenger,
      SnackBar(content: Text(l10n.subtitleUploadUnreadable)),
    );
    return null;
  }
  if (bytes.isEmpty) {
    trySnackBar(
      messenger,
      SnackBar(content: Text(l10n.subtitleUploadUnreadable)),
    );
    return null;
  }
  if (!context.mounted) return null;
  final format = subtitleUploadFormat(file.extension);

  final hasExternal = existingStreams.any((s) => s['IsExternal'] == true);
  Future<String?> scan() => findDuplicateSubtitle(
    api: uploader,
    itemId: item.id,
    mediaSourceId: sourceId,
    streams: existingStreams,
    bytes: bytes,
    unknownName: l10n.unknown,
  );
  final duplicate = hasExternal
      ? await withProgressSnackBar(
          messenger,
          l10n.subtitleUploadChecking,
          scan,
        )
      : null;
  if (!context.mounted) return null;
  if (duplicate != null) {
    final upload = await dialog(
      () => showDialog<int>(
        context: context,
        useRootNavigator: useRootNavigator,
        builder: (dialogContext) => AlertDialog(
          content: Text(l10n.subtitleUploadDuplicate(duplicate)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              autofocus: true,
              onPressed: () => Navigator.of(dialogContext).pop(1),
              child: Text(l10n.subtitleUploadAnyway),
            ),
          ],
        ),
      ),
    );
    if (upload != 1 || !context.mounted) return null;
  }

  final languages = subtitleUploadLanguages(
    defaultUploadSubtitleLanguage(context),
  );
  final choice = await dialog(
    () => TrackSelectorDialog.show(
      context,
      title: l10n.subtitleUploadLanguageTitle,
      options: [
        for (final entry in languages)
          TrackOption(label: entry.value, subtitle: entry.key),
      ],
      selectedIndex: 0,
      useRootNavigator: useRootNavigator,
    ),
  );
  if (choice == null || choice >= languages.length || !context.mounted) {
    return null;
  }
  final language = languages[choice].key;

  try {
    final outcome = SubtitlePollOutcome();
    final newStream = await withProgressSnackBar(
      messenger,
      l10n.uploadingSubtitle,
      () async {
        await uploader.uploadSubtitle(
          targetId,
          data: bytes,
          language: language,
          format: format,
        );
        return awaitNewStream(outcome);
      },
    );
    return SubtitleUploadResult(
      stream: newStream,
      refreshError: newStream == null && outcome.allFailed
          ? outcome.lastError
          : null,
    );
  } catch (error) {
    if (!context.mounted) return null;
    trySnackBar(
      messenger,
      SnackBar(
        content: Text(
          remoteSubtitleErrorMessage(error, l10n, action: l10n.upload),
        ),
      ),
    );
    return null;
  }
}

/// The message for a finished upload that has no selection step of its own
/// ([selected] false) or whose stream did not show up.
String subtitleUploadResultMessage(
  AppLocalizations l10n,
  SubtitleUploadResult result, {
  required bool selected,
}) {
  final stream = result.stream;
  if (stream == null) {
    final error = result.refreshError;
    return error != null
        ? l10n.subtitleUploadedRefreshFailed(
            error is DioException
                ? (error.message ?? error.type.name)
                : '$error',
          )
        : l10n.subtitleUploadedPending;
  }
  if (!selected) return l10n.subtitleUploaded;
  return l10n.subtitleUploadedSelected(
    stream['DisplayTitle'] as String? ??
        stream['Title'] as String? ??
        stream['Language'] as String? ??
        l10n.unknown,
  );
}
