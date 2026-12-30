import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/services/iptv/iptv_models.dart';
import '../../../data/services/iptv/iptv_source_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import 'settings_app_bar.dart';

/// Manage server Live TV tuners (such as Plex DVR tuners & Plex Free Live TV)
/// alongside direct Xtream Codes and M3U IPTV playlists.
class IptvSourcesScreen extends StatefulWidget {
  const IptvSourcesScreen({super.key});

  @override
  State<IptvSourcesScreen> createState() => _IptvSourcesScreenState();
}

class _IptvSourcesScreenState extends State<IptvSourcesScreen> {
  final _iptv = GetIt.instance.isRegistered<IptvSourceService>()
      ? GetIt.instance<IptvSourceService>()
      : null;

  List<LiveTvTunerSource> _serverSources = const [];
  bool _loadingTuners = true;

  @override
  void initState() {
    super.initState();
    _iptv?.addListener(_onChanged);
    unawaited(_loadServerSources());
  }

  @override
  void dispose() {
    _iptv?.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _loadServerSources() async {
    final sources = <LiveTvTunerSource>[];
    if (GetIt.instance.isRegistered<MediaServerClient>()) {
      final client = GetIt.instance<MediaServerClient>();
      final liveTv = client.liveTvApi;
      if (liveTv is LiveTvSourceProvider) {
        try {
          sources.addAll(await (liveTv as LiveTvSourceProvider).getTunerSources());
        } catch (_) {
          // Fall back to empty tuner list if server cannot be reached.
        }
      } else if (client.features.supportsLiveTv) {
        sources.add(
          LiveTvTunerSource(
            id: IptvSourceService.serverSourceId,
            name: '${client.serverType.productName} Live TV',
            kind: 'server',
          ),
        );
      }
    }
    if (!mounted) return;
    setState(() {
      _serverSources = sources;
      _loadingTuners = false;
    });
  }

  String _playlistSubtitle(IptvPlaylistConfig p) {
    if (p.isXtream) {
      final host = Uri.tryParse(p.serverUrl.trim())?.host ?? p.serverUrl.trim();
      return 'Xtream Codes · $host · ${p.streamFormat.name.toUpperCase()}';
    }
    final host = Uri.tryParse(p.m3uUrl.trim())?.host ?? p.m3uUrl.trim();
    return 'M3U · $host';
  }

  Future<void> _openPlaylistDialog({
    required IptvPlaylistType type,
    IptvPlaylistConfig? existing,
  }) async {
    final iptv = _iptv;
    if (iptv == null) return;
    final saved = await showFocusRestoringDialog<IptvPlaylistConfig>(
      context: context,
      builder: (ctx) => _PlaylistEditorDialog(
        iptv: iptv,
        type: existing?.type ?? type,
        existing: existing,
      ),
    );
    if (saved == null || !mounted) return;
    await iptv.upsertPlaylist(saved);
  }

  Future<void> _confirmDelete(IptvPlaylistConfig playlist) async {
    final iptv = _iptv;
    if (iptv == null) return;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: AppColorScheme.surface,
        title: Text(l10n.iptvDeletePlaylistTitle),
        content: Text(l10n.iptvDeletePlaylistBody(playlist.name)),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await iptv.removePlaylist(playlist.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final iptv = _iptv;
    final playlists = iptv?.playlists ?? const <IptvPlaylistConfig>[];
    final theme = Theme.of(context);
    final sectionStyle = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );

    return withCleanSettingsTypography(
      context,
      RequestInitialFocus(
        child: Scaffold(
          appBar: buildSettingsAppBar(context, Text(l10n.iptvSourcesTitle)),
          body: ListView(
            padding: const EdgeInsets.only(bottom: 32),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
                child: Text(l10n.iptvServerTunersSection, style: sectionStyle),
              ),
              adaptiveListSection(
                children: [
                  if (_loadingTuners)
                    const ListTile(
                      leading: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      title: Text('...'),
                    )
                  else if (_serverSources.isEmpty)
                    ListTile(
                      leading: const Icon(Icons.tv_off),
                      title: Text(l10n.iptvNoServerTuners),
                    )
                  else
                    for (var i = 0; i < _serverSources.length; i++)
                      SwitchListTile(
                        autofocus: i == 0,
                        secondary: Icon(
                          _serverSources[i].kind == 'cloud'
                              ? Icons.cloud_outlined
                              : Icons.settings_input_antenna,
                        ),
                        title: Text(_serverSources[i].name),
                        value:
                            iptv?.isServerSourceEnabled(_serverSources[i].id) ??
                            true,
                        onChanged: iptv == null
                            ? null
                            : (enabled) => iptv.setServerSourceEnabled(
                                _serverSources[i].id,
                                enabled,
                              ),
                      ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
                child: Text(l10n.iptvPlaylistsSection, style: sectionStyle),
              ),
              adaptiveListSection(
                children: [
                  if (playlists.isEmpty)
                    ListTile(
                      leading: const Icon(Icons.playlist_play),
                      title: Text(l10n.iptvNoPlaylists),
                    )
                  else
                    for (final playlist in playlists)
                      ListTile(
                        leading: Switch(
                          value: playlist.enabled,
                          onChanged: iptv == null
                              ? null
                              : (enabled) => iptv.setPlaylistEnabled(
                                  playlist.id,
                                  enabled,
                                ),
                        ),
                        title: Text(playlist.name),
                        subtitle: Text(_playlistSubtitle(playlist)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: l10n.iptvRefreshPlaylist,
                              icon: const Icon(Icons.refresh),
                              onPressed: iptv == null
                                  ? null
                                  : () {
                                      iptv.invalidateCache(playlist.id);
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            l10n.iptvPlaylistRefreshed(
                                              playlist.name,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                            ),
                            IconButton(
                              tooltip: l10n.iptvEditPlaylist,
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () => _openPlaylistDialog(
                                type: playlist.type,
                                existing: playlist,
                              ),
                            ),
                            IconButton(
                              tooltip: l10n.delete,
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _confirmDelete(playlist),
                            ),
                          ],
                        ),
                      ),
                ],
              ),
              if (iptv != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      FilledButton.icon(
                        onPressed: () => _openPlaylistDialog(
                          type: IptvPlaylistType.xtreamCodes,
                        ),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.iptvAddXtream),
                      ),
                      OutlinedButton.icon(
                        onPressed: () =>
                            _openPlaylistDialog(type: IptvPlaylistType.m3u),
                        icon: const Icon(Icons.playlist_add),
                        label: Text(l10n.iptvAddM3u),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlaylistEditorDialog extends StatefulWidget {
  const _PlaylistEditorDialog({
    required this.iptv,
    required this.type,
    this.existing,
  });

  final IptvSourceService iptv;
  final IptvPlaylistType type;
  final IptvPlaylistConfig? existing;

  @override
  State<_PlaylistEditorDialog> createState() => _PlaylistEditorDialogState();
}

class _PlaylistEditorDialogState extends State<_PlaylistEditorDialog> {
  late final TextEditingController _name;
  late final TextEditingController _serverUrl;
  late final TextEditingController _username;
  late final TextEditingController _password;
  late final TextEditingController _m3uUrl;
  late final TextEditingController _xmltvUrl;
  late IptvStreamFormat _streamFormat;

  bool _testing = false;
  String? _statusMessage;
  bool _statusOk = false;

  bool get _isXtream => widget.type == IptvPlaylistType.xtreamCodes;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _name = TextEditingController(text: e?.name ?? '');
    _serverUrl = TextEditingController(text: e?.serverUrl ?? '');
    _username = TextEditingController(text: e?.username ?? '');
    _password = TextEditingController(text: e?.password ?? '');
    _m3uUrl = TextEditingController(text: e?.m3uUrl ?? '');
    _xmltvUrl = TextEditingController(text: e?.xmltvUrl ?? '');
    _streamFormat = e?.streamFormat ?? IptvStreamFormat.ts;
  }

  @override
  void dispose() {
    _name.dispose();
    _serverUrl.dispose();
    _username.dispose();
    _password.dispose();
    _m3uUrl.dispose();
    _xmltvUrl.dispose();
    super.dispose();
  }

  IptvPlaylistConfig _buildDraft() => IptvPlaylistConfig(
    id: widget.existing?.id ?? IptvSourceService.newPlaylistId(),
    name: _name.text.trim(),
    type: widget.type,
    enabled: widget.existing?.enabled ?? true,
    serverUrl: _serverUrl.text.trim(),
    username: _username.text.trim(),
    password: _password.text,
    m3uUrl: _m3uUrl.text.trim(),
    xmltvUrl: _xmltvUrl.text.trim(),
    streamFormat: _streamFormat,
  );

  String _describeResult(AppLocalizations l10n, IptvTestResult result) {
    if (result.success) {
      return l10n.iptvTestSuccess(result.channelCount, result.groupCount);
    }
    return switch (result.failure) {
      IptvTestFailure.invalidAddress => l10n.iptvTestInvalidAddress,
      IptvTestFailure.authFailed => l10n.iptvTestAuthFailed,
      IptvTestFailure.network => l10n.iptvTestNetworkError(
        result.detail ?? 'error',
      ),
      IptvTestFailure.empty => l10n.iptvTestEmpty,
      IptvTestFailure.badResponse || null => l10n.iptvTestBadResponse,
    };
  }

  Future<void> _test() async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _testing = true;
      _statusMessage = l10n.iptvTesting;
      _statusOk = false;
    });
    final result = await widget.iptv.testPlaylist(_buildDraft());
    if (!mounted) return;
    setState(() {
      _testing = false;
      _statusOk = result.success;
      _statusMessage = _describeResult(l10n, result);
    });
  }

  void _save() {
    final l10n = AppLocalizations.of(context);
    final draft = _buildDraft();
    if (!draft.isValid) {
      setState(() {
        _statusOk = false;
        _statusMessage = l10n.iptvTestInvalidAddress;
      });
      return;
    }
    Navigator.of(context).pop(draft);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = widget.existing != null
        ? l10n.iptvEditPlaylist
        : (_isXtream ? l10n.iptvAddXtream : l10n.iptvAddM3u);
    return AlertDialog(
      backgroundColor: AppColorScheme.surface,
      title: Text(title),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _name,
                decoration: InputDecoration(labelText: l10n.iptvPlaylistName),
              ),
              const SizedBox(height: 12),
              if (_isXtream) ...[
                TextField(
                  controller: _serverUrl,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: l10n.iptvServerUrl,
                    hintText: 'https://example.com:47443',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _username,
                  decoration: InputDecoration(labelText: l10n.iptvUsername),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: l10n.iptvPassword,
                    helperText: l10n.iptvPasswordSavedHint,
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<IptvStreamFormat>(
                  initialValue: _streamFormat,
                  decoration: InputDecoration(labelText: l10n.iptvStreamFormat),
                  items: const [
                    DropdownMenuItem(
                      value: IptvStreamFormat.ts,
                      child: Text('MPEG-TS (.ts)'),
                    ),
                    DropdownMenuItem(
                      value: IptvStreamFormat.m3u8,
                      child: Text('HLS (.m3u8)'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => _streamFormat = value);
                  },
                ),
              ] else ...[
                TextField(
                  controller: _m3uUrl,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: l10n.iptvM3uUrl,
                    hintText: 'https://example.com/playlist.m3u',
                  ),
                ),
              ],
              const SizedBox(height: 12),
              TextField(
                controller: _xmltvUrl,
                keyboardType: TextInputType.url,
                decoration: InputDecoration(
                  labelText: l10n.iptvXmltvUrlOptional,
                  hintText: 'https://example.com/xmltv.xml',
                ),
              ),
              if (_statusMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  _statusMessage!,
                  style: TextStyle(
                    color: _testing
                        ? Colors.white70
                        : (_statusOk
                              ? const Color(0xFF69F0AE)
                              : const Color(0xFFFF8A80)),
                    fontSize: 13,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        adaptiveDialogAction(
          onPressed: _testing ? null : _test,
          child: Text(l10n.iptvTestConnection),
        ),
        adaptiveDialogAction(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        adaptiveDialogAction(
          onPressed: _save,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
