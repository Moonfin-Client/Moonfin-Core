import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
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

/// The extensions handed to the picker: each one in lower case, upper case
/// and capitalised, because the Linux file chooser matches them literally
/// and would hide `Movie.SRT`.
List<String> subtitleUploadPickerExtensions() => {
  for (final extension in kSubtitleUploadExtensions) ...[
    extension,
    extension.toUpperCase(),
    '${extension[0].toUpperCase()}${extension.substring(1)}',
  ],
}.toList();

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
/// subtitle language, else the language the app is shown in.
String defaultUploadSubtitleLanguage() {
  final preferred = GetIt.instance<UserPreferences>().get(
    UserPreferences.defaultSubtitleLanguage,
  );
  final code = toIso3Language(
    normalizeLanguage(
      preferred.isNotEmpty
          ? preferred
          : WidgetsBinding.instance.platformDispatcher.locale.languageCode,
    ),
  );
  return kIso6392Languages.containsKey(code) ? code : 'eng';
}

/// Whether [itemsApi] is for a server that takes uploaded subtitle files.
///
/// Not offered on TV: the action opens a file picker, which a remote cannot
/// use to browse a device.
bool supportsSubtitleUpload(ItemsApi itemsApi) =>
    itemsApi is SubtitleUploadApi && !PlatformDetection.isTV;

/// Languages for the upload list: the default first, then the app's usual order.
List<MapEntry<String, String>> subtitleUploadLanguages() {
  final first = defaultUploadSubtitleLanguage();
  return [
    MapEntry(first, kIso6392Languages[first] ?? first),
    ...kIso6392Languages.entries.where((entry) => entry.key != first),
  ];
}

/// The name of the external subtitle of [item] whose text is the same as
/// [bytes], or null when there is none.
///
/// Each external stream in [streams] is fetched from the server in its own
/// format and compared by [subtitleFingerprint], so a copy saved with other
/// line endings, a byte order mark or another encoding still counts. A stream
/// that cannot be fetched is skipped: the check never blocks an upload.
Future<String?> findDuplicateSubtitle({
  required SubtitleUploadApi api,
  required String itemId,
  required String mediaSourceId,
  required List<Map<String, dynamic>> streams,
  required Uint8List bytes,
  required String unknownName,
}) async {
  final wanted = subtitleFingerprint(bytes);
  for (final stream in streams) {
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
          .timeout(const Duration(seconds: 15));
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

/// Picks a subtitle file, asks for its language and attaches it to [item].
///
/// Returns null when the viewer backs out or the upload fails (a message has
/// been shown either way). Otherwise returns the new subtitle stream once the
/// server lists it, or an empty map when it has not shown up yet; the caller
/// selects it and refreshes whatever it displays.
///
/// [existingStreams] are the item's subtitle streams in the media source
/// [mediaSourceId]; an upload whose text matches one of the external ones is
/// refused with a message naming it.
///
/// [awaitNewStream] waits for the stream to appear and is told by the caller
/// how, since each screen refreshes the item its own way. [wrapDialog] lets the
/// player keep its controls from hiding while a dialog is open.
Future<Map<String, dynamic>?> uploadSubtitleFromFile(
  BuildContext context, {
  required MediaServerClient client,
  required AggregatedItem item,
  required Future<Map<String, dynamic>?> Function() awaitNewStream,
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

  final picked = await FilePicker.pickFiles(
    dialogTitle: l10n.subtitleUploadPickerTitle(
      subtitleUploadExtensionsLabel(),
    ),
    lockParentWindow: true,
    type: subtitlePickerNeedsUnfilteredType() ? FileType.any : FileType.custom,
    allowedExtensions: subtitlePickerNeedsUnfilteredType()
        ? null
        : subtitleUploadPickerExtensions(),
    withData: true,
  );
  if (picked == null || picked.files.isEmpty || !context.mounted) return null;

  final file = picked.files.first;
  if (!isSupportedSubtitleExtension(file.extension)) {
    trySnackBar(
      messenger,
      SnackBar(
        content: Text(
          l10n.subtitleUploadUnsupportedType(
            (file.extension ?? '').isEmpty ? '?' : '.${file.extension}',
            subtitleUploadExtensionsLabel(),
          ),
        ),
      ),
    );
    return null;
  }
  var bytes = file.bytes;
  final path = file.path;
  if (bytes == null && path != null) {
    try {
      bytes = await File(path).readAsBytes();
    } catch (_) {
      bytes = null;
    }
  }
  if (bytes == null || bytes.isEmpty) {
    trySnackBar(
      messenger,
      SnackBar(content: Text(l10n.subtitleUploadUnreadable)),
    );
    return null;
  }
  final format = subtitleUploadFormat(file.extension);

  final duplicate = await findDuplicateSubtitle(
    api: uploader,
    itemId: item.id,
    mediaSourceId:
        mediaSourceId ??
        item.mediaSources.firstOrNull?['Id']?.toString() ??
        item.id,
    streams: existingStreams,
    bytes: bytes,
    unknownName: l10n.unknown,
  );
  if (!context.mounted) return null;
  if (duplicate != null) {
    trySnackBar(
      messenger,
      SnackBar(content: Text(l10n.subtitleUploadDuplicate(duplicate))),
    );
    return null;
  }

  final languages = subtitleUploadLanguages();
  Future<int?> openDialog() => TrackSelectorDialog.show(
    context,
    title: l10n.subtitleUploadLanguageTitle,
    options: [
      for (final entry in languages)
        TrackOption(label: entry.value, subtitle: entry.key),
    ],
    selectedIndex: 0,
    useRootNavigator: useRootNavigator,
  );
  final choice = await (wrapDialog != null
      ? wrapDialog(openDialog)
      : openDialog());
  if (choice == null || choice >= languages.length || !context.mounted) {
    return null;
  }
  final language = languages[choice].key;

  try {
    final newStream = await withProgressSnackBar(
      messenger,
      l10n.uploadingSubtitle,
      () async {
        await uploader.uploadSubtitle(
          item.id,
          data: bytes!,
          language: language,
          format: format,
        );
        return awaitNewStream();
      },
    );
    return newStream ?? const <String, dynamic>{};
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
