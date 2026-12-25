import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../data/services/seerr/seerr_error.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/seerr_preferences.dart';
import '../track_selector_dialog.dart';
import 'seerr_advanced_request_options.dart';
import 'seerr_quota_row.dart';
import 'seerr_tv_controls.dart';

/// How a run of requests for a collection's movies went.
class SeerrCollectionRequestResult {
  final int requested;
  final int total;
  final SeerrRequestErrorKind? firstErrorKind;

  const SeerrCollectionRequestResult({
    required this.requested,
    required this.total,
    this.firstErrorKind,
  });

  bool get allSucceeded => requested >= total;
}

/// The movies in [collection] the viewer could still request in HD, or with
/// [is4k] in 4K. Blocklisted movies are left out, and anything pending,
/// processing or available on that track can't be asked for again.
///
/// Deleted counts as requestable. The files are gone, which is the whole
/// reason to ask for it a second time.
List<SeerrDiscoverItem> requestableCollectionParts(
  SeerrCollection? collection, {
  required bool is4k,
}) => [
  for (final p in collection?.parts ?? const <SeerrDiscoverItem>[])
    if (_requestable(p.mediaInfo, is4k)) p,
];

bool _requestable(SeerrMediaInfo? info, bool is4k) {
  if (info == null) return true;
  if (info.status == SeerrMediaStatus.blocklisted) return false;
  final status =
      (is4k ? info.status4k : info.status) ?? SeerrMediaStatus.unknown;
  return status == SeerrMediaStatus.unknown ||
      status == SeerrMediaStatus.deleted;
}

bool _canRequestMovies(SeerrUser user) =>
    user.hasPermission(SeerrPermission.request) ||
    user.hasPermission(SeerrPermission.requestMovie);

/// Whether [user] has anything in [collection] left to request. [has4k] is
/// whether Seerr has a 4K server for movies to send one to.
bool canRequestCollection(
  SeerrUser? user,
  SeerrCollection? collection, {
  required bool has4k,
}) =>
    user != null &&
    _canRequestMovies(user) &&
    (requestableCollectionParts(collection, is4k: false).isNotEmpty ||
        (has4k &&
            user.canRequest4kMovies &&
            requestableCollectionParts(collection, is4k: true).isNotEmpty));

/// Opens the sheet for requesting [collection]'s movies, with the 4K switch
/// only where Seerr [has4k]. [onRequested] runs once any request went through,
/// so the page can show where they stand.
Future<void> showSeerrCollectionRequestSheet(
  BuildContext context, {
  required SeerrCollection collection,
  required SeerrUser user,
  required bool has4k,
  VoidCallback? onRequested,
}) {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.maybeOf(context);
  return showStyledPlayerDialog<void>(
    context,
    title: l10n.requestCollection,
    builder: (_) => SeerrCollectionRequestSheet(
      collection: collection,
      user: user,
      has4k: has4k,
      onResult: (result) {
        if (result.requested > 0) onRequested?.call();
        messenger?.showSnackBar(_resultSnackBar(result, l10n));
      },
    ),
  );
}

SnackBar _resultSnackBar(
  SeerrCollectionRequestResult result,
  AppLocalizations l10n,
) {
  var message = result.allSucceeded
      ? l10n.requestedMoviesCount(result.requested)
      : l10n.requestedMoviesPartial(result.requested, result.total);
  final reason = result.allSucceeded
      ? null
      : switch (result.firstErrorKind) {
          SeerrRequestErrorKind.quotaExceeded => l10n.requestErrorQuota,
          SeerrRequestErrorKind.blocklisted => l10n.requestErrorBlocklisted,
          SeerrRequestErrorKind.permission => l10n.requestErrorPermission,
          _ => null,
        };
  if (reason != null) message = '$message ($reason)';
  return SnackBar(
    content: Text(message),
    backgroundColor: result.allSucceeded
        ? Colors.green[700]
        : Colors.orange[800],
    behavior: SnackBarBehavior.floating,
  );
}

/// Picks which of a collection's movies to request, in HD or 4K, and asks
/// Seerr for each in turn.
class SeerrCollectionRequestSheet extends StatefulWidget {
  final SeerrCollection collection;
  final SeerrUser user;
  final bool has4k;
  final void Function(SeerrCollectionRequestResult result) onResult;

  const SeerrCollectionRequestSheet({
    super.key,
    required this.collection,
    required this.user,
    required this.has4k,
    required this.onResult,
  });

  @override
  State<SeerrCollectionRequestSheet> createState() =>
      _SeerrCollectionRequestSheetState();
}

class _SeerrCollectionRequestSheetState
    extends State<SeerrCollectionRequestSheet> {
  bool _is4k = false;
  bool _submitting = false;
  int _progress = 0;
  SeerrQuota? _quota;
  final Set<int> _selected = {};
  late final SeerrAdvancedRequestController _advanced;
  final _seerrPrefs = GetIt.instance<SeerrPreferences>();

  bool get _canRequest4k => widget.has4k && widget.user.canRequest4kMovies;
  bool get _canRequestAdvanced => widget.user.hasAdvancedRequestPermission;

  @override
  void initState() {
    super.initState();
    _advanced = SeerrAdvancedRequestController(isTv: false, is4k: _is4k);
    _applySavedPreferences(resetSelection: false);
    if (_canRequestAdvanced) _advanced.load();
    _selectAll();
    _loadQuota();
  }

  @override
  void dispose() {
    _advanced.dispose();
    super.dispose();
  }

  Future<void> _loadQuota() async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final quota = await repo.getUserQuota(widget.user.id);
      if (!mounted) return;
      setState(() {
        _quota = quota;
        if (_selected.length > _selectionCap) _selectAll();
      });
    } catch (_) {}
  }

  void _applySavedPreferences({bool resetSelection = true}) {
    _advanced.applySavedPreferences(
      serverId: _is4k
          ? _seerrPrefs.fourKMovieServerId
          : _seerrPrefs.hdMovieServerId,
      profileId: _is4k
          ? _seerrPrefs.fourKMovieProfileId
          : _seerrPrefs.hdMovieProfileId,
      rootFolderId: _is4k
          ? _seerrPrefs.fourKMovieRootFolderId
          : _seerrPrefs.hdMovieRootFolderId,
      resetSelection: resetSelection,
      is4k: _is4k,
    );
  }

  List<SeerrDiscoverItem> get _requestable =>
      requestableCollectionParts(widget.collection, is4k: _is4k);

  SeerrQuotaDetail? get _movieQuota => _quota?.movie;

  int get _selectionCap {
    final quota = _movieQuota;
    if (quota == null || quota.isUnlimited) return _requestable.length;
    final remaining = quota.remaining;
    if (remaining == null) return _requestable.length;
    return remaining.clamp(0, _requestable.length);
  }

  void _selectAll() {
    _selected
      ..clear()
      ..addAll(_requestable.take(_selectionCap).map((p) => p.id));
  }

  bool get _allSelected =>
      _selected.length >= _selectionCap && _selectionCap > 0;

  /// Asks for each picked movie in turn. A duplicate counts as asked, and a
  /// quota failure stops the run since the rest would fail the same way.
  Future<void> _submit() async {
    if (_submitting || _selected.isEmpty) return;
    final ids = _selected.toList();
    // Read once, so every movie goes out with what was confirmed even if the
    // options change or finish loading along the way.
    final is4k = _is4k;
    final profileId = _advanced.effectiveProfileId;
    final rootFolder = _advanced.effectiveRootFolderPath;
    final serverId = _advanced.effectiveServerId;
    setState(() {
      _submitting = true;
      _progress = 0;
    });

    var ok = 0;
    SeerrRequestErrorKind? firstErrorKind;
    final repo = await GetIt.instance.getAsync<SeerrRepository>();
    for (final id in ids) {
      if (mounted) setState(() => _progress++);
      try {
        await repo.createRequest(
          mediaId: id,
          mediaType: 'movie',
          is4k: is4k,
          profileId: profileId,
          rootFolder: rootFolder,
          serverId: serverId,
        );
        ok++;
      } on SeerrRequestException catch (e) {
        if (e.kind == SeerrRequestErrorKind.duplicate) {
          ok++;
          continue;
        }
        firstErrorKind ??= e.kind;
        if (e.kind == SeerrRequestErrorKind.quotaExceeded) break;
      } catch (_) {
        firstErrorKind ??= SeerrRequestErrorKind.unknown;
      }
    }

    final result = SeerrCollectionRequestResult(
      requested: ok,
      total: ids.length,
      firstErrorKind: firstErrorKind,
    );
    if (mounted) Navigator.of(context).pop();
    widget.onResult(result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final parts = [
      for (final p in widget.collection.parts)
        if (p.mediaInfo?.status != SeerrMediaStatus.blocklisted) p,
    ];
    final requestableIds = _requestable.map((p) => p.id).toSet();
    final quota = _movieQuota;
    final overCap =
        quota != null && !quota.isUnlimited && _selected.length > _selectionCap;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SeerrToggleRow(
            title: '${l10n.selectAll} (${_requestable.length})',
            value: _allSelected,
            checkbox: true,
            autofocus: true,
            onChanged: _submitting
                ? null
                : (v) => setState(() {
                    if (v) {
                      _selectAll();
                    } else {
                      _selected.clear();
                    }
                  }),
          ),
          const Divider(color: Colors.white12, height: 1),
          // In the sheet's own scroll view: a remote skips a list that
          // scrolls on its own, and went from Select All straight past it.
          for (final part in parts) _buildPartTile(part, requestableIds, l10n),
          if (_canRequest4k)
            SeerrToggleRow(
              title: l10n.uhd4k,
              value: _is4k,
              onChanged: _submitting
                  ? null
                  : (v) => setState(() {
                      _is4k = v;
                      _applySavedPreferences();
                      _selectAll();
                    }),
            ),
          if (_canRequestAdvanced) ...[
            const Divider(color: Colors.white12),
            SeerrAdvancedRequestOptions(controller: _advanced),
          ],
          if (quota != null && !quota.isUnlimited) ...[
            const SizedBox(height: 12),
            SeerrQuotaRow(
              label: l10n.movieQuotaRemaining(
                quota.remaining ?? 0,
                quota.limit ?? 0,
              ),
              blocked: overCap,
            ),
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: SeerrDialogButton(
                  label: l10n.cancel,
                  onPressed: _submitting
                      ? null
                      : () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SeerrDialogButton(
                  label: l10n.requestMoviesCount(_selected.length),
                  primary: true,
                  primaryColor: const Color(0xFF6366F1),
                  busy: _submitting,
                  busyLabel: l10n.requestingProgress(
                    _progress,
                    _selected.length,
                  ),
                  onPressed: _submitting || _selected.isEmpty || overCap
                      ? null
                      : _submit,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPartTile(
    SeerrDiscoverItem part,
    Set<int> requestableIds,
    AppLocalizations l10n,
  ) {
    final requestable = requestableIds.contains(part.id);
    final selected = _selected.contains(part.id);
    final date = part.releaseDate ?? part.firstAirDate;
    final year = date != null && date.length >= 4 ? date.substring(0, 4) : null;
    final info = part.mediaInfo;
    final status = (_is4k ? info?.status4k : info?.status) ?? 1;

    String? statusLabel;
    if (!requestable) {
      statusLabel = switch (status) {
        4 || 5 => l10n.seerrAvailableStatus,
        2 || 3 => l10n.seerrRequestedStatus,
        _ => null,
      };
    }

    return SeerrToggleRow(
      title: year != null ? '${part.displayTitle} ($year)' : part.displayTitle,
      value: requestable ? selected : false,
      checkbox: true,
      trailing: statusLabel != null
          ? Text(
              statusLabel,
              style: TextStyle(
                color: SeerrMediaStatus.isAvailable(status)
                    ? Colors.green[300]
                    : Colors.blue[200],
                fontSize: 11.5,
              ),
            )
          : null,
      onChanged: requestable && !_submitting
          ? (v) => setState(() {
              if (v) {
                if (_selected.length < _selectionCap) {
                  _selected.add(part.id);
                }
              } else {
                _selected.remove(part.id);
              }
            })
          : null,
    );
  }
}
