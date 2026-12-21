import 'dart:async';

import 'package:dio/dio.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';

import 'silo_capabilities_translator.dart';
import 'silo_plan_mapper.dart';
import 'silo_playback_context.dart';
import 'silo_playback_sessions.dart';
import 'silo_subtitles.dart';

/// Resolves a Silo item to a playable stream.
///
/// Silo has no `PlaybackInfo` negotiation: the client posts what it can play
/// to `POST /api/v2/playback/start` and receives one plan, which opens a
/// session. The plan is the whole instruction: which delivery, the
/// stream URL, the timeline, the tracks.
class SiloMediaStreamResolver
    implements MediaStreamResolver, StreamReplanner, StreamCredentialRefresher {
  SiloMediaStreamResolver(
    this._client, {
    SiloPlaybackEnvironment Function()? environment,
    Future<void> Function(Duration)? sleep,
  }) : _environment = environment ?? (() => const SiloPlaybackEnvironment()),
       _sleep = sleep ?? Future<void>.delayed;

  final MediaServerClient _client;

  /// The video codec each item's device failed to decode, from a replan with
  /// [ReplanRequest.sourceVideoDecodeFailed]. A forced-transcode start of the
  /// item (the manager's fallback when that replan is refused) avoids it too.
  final _decodeFailedVideo = <String, String>{};

  /// The device and its player, asked at each start.
  final SiloPlaybackEnvironment Function() _environment;

  /// Waits between start retries. Tests pass one that returns at once.
  final Future<void> Function(Duration) _sleep;

  /// How long an interrupted start is retried with the identical body, as
  /// Silo's web player does. Each request may take
  /// [SiloPlaybackApi.startTimeout] of it.
  static const startRetryBudget = Duration(seconds: 60);

  SiloPlaybackSessions get _sessions => SiloPlaybackSessions.of(_client);

  SiloMediaServerClient get _silo {
    final client = _client;
    if (client is SiloMediaServerClient) return client;
    throw StateError('${client.runtimeType} is not a Silo client');
  }

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
  }) async {
    final client = _silo;
    final itemId = MediaStreamResolver.extractItemId(mediaItem);
    final profileId = client.profileId;
    if (profileId == null || profileId.isEmpty) {
      throw StateError('Silo playback needs the profile it plays as');
    }
    final file = await _file(mediaItem, itemId, mediaSourceId);

    final api = client.playbackApi;
    final server = await _playable(api);

    // Only a forced transcode: an ordinary start of the item (a new play)
    // offers everything again.
    if (enableDirectStream) _decodeFailedVideo.remove(itemId);
    final failedVideoCodec = enableDirectStream
        ? null
        : _decodeFailedVideo[itemId];

    final environment = _environment();
    // Built from the features [playable] advertises, so a retry under a new
    // installation asks only for what that server reads.
    Map<String, dynamic> body(SiloPlaybackCapabilities playable) {
      final capabilities = siloCapabilitiesFromDeviceProfile(
        deviceProfile ?? const {},
        // The player's own profile 7 conversion or profile 8 base layer
        // would win it the original file, so a start that asks for a server
        // stream (a Dolby Vision transcode the viewer picked) offers neither.
        traits: enableDirectPlay
            ? environment.traits
            : environment.traits.withoutOwnDolbyVisionHandling(),
        channelCeilingsByCodec: playable.has('codec_channel_ceilings_v1'),
      );
      dynamic clientCapabilities = capabilities.clientCapabilities;
      dynamic context = siloPlaybackContext(
        environment: environment,
        appVersion: client.deviceInfo.appVersion,
        capabilities: capabilities,
      );
      if (failedVideoCodec != null) {
        final constrained = _avoidSourceVideo(
          capabilities: clientCapabilities,
          context: context,
          failedVideoCodec: failedVideoCodec,
        );
        clientCapabilities = constrained.capabilities;
        context = constrained.context;
      }
      // A version the viewer picked plays as that version, on a server that
      // can keep an attempt on one file.
      final pinned =
          file.pinned(
            picked: pinMediaSource && (mediaSourceId?.isNotEmpty ?? false),
          ) &&
          playable.has('fixed_media_file_v1');
      return {
        'protocol_version': 3,
        'client_features': capabilities.clientFeatures,
        'file_id': file.fileId,
        'profile_id': profileId,
        'playback_attempt_id': siloNewUuid(),
        'installation_id': playable.installationId,
        'quality_preference': 'auto',
        // Moonfin draws ASS itself but can't fetch a sidecar's fonts, so a
        // simplified rendering is acceptable.
        'subtitle_fidelity_preference': 'compatible',
        'metered': false,
        'client_capabilities': clientCapabilities,
        'client_playback_context': context,
        'start_position': siloStartPosition(startTimeTicks),
        'audio_track_index': ?_audioOrdinal(file.source, audioStreamIndex),
        // Off (-1) or no choice sends none, which plays without.
        'subtitle_track_index': ?siloListedSubtitleIndex(
          file.source,
          subtitleStreamIndex,
        ),
        'bandwidth_cap_kbps': ?_kbps(maxStreamingBitrate),
        if (pinned) 'allow_alternate_versions': false,
      };
    }

    var installation = server.installationId;
    var channelCeilingsByCodec = server.has('codec_channel_ceilings_v1');
    var request = body(server);
    Map<String, dynamic> decision;
    try {
      decision = await _startOrRefuse(api, request);
    } catch (error) {
      if (!SiloPlaybackApi.isInstallationChanged(error)) rethrow;
      // The server was reset or replaced since the capabilities were read:
      // read them again and start a new attempt under the new installation.
      final replaced = await _playable(api, refresh: true);
      installation = replaced.installationId;
      channelCeilingsByCodec = replaced.has('codec_channel_ceilings_v1');
      request = body(replaced);
      decision = await _startOrRefuse(api, request);
    }

    final plan = (decision['playback_plan'] as Map?)?.cast<String, dynamic>();
    final sessionId = decision['session_id'] ?? plan?['session_id'];
    if (decision['outcome'] != 'playable' ||
        plan == null ||
        sessionId is! String) {
      throw siloRefusal(decision);
    }

    final source = await _sourceOfPlan(
      plan,
      itemId: itemId,
      knownId: file.fileId,
      known: file.source,
      sources: file.sources,
    );
    final resolution = siloPlanToResolution(
      plan: plan,
      sessionId: sessionId,
      baseUrl: client.baseUrl,
      mediaSource: source,
      directPlayRequested: enableDirectPlay,
      auth: await _streamAuth(client),
      tokenInEveryUrl: !environment.traits.sendsRequestHeaders,
      referenceOnly: environment.traits.authorizesByStreamReference,
      requestedSubtitleStreamIndex: subtitleStreamIndex,
    );
    _sessions.add(
      SiloPlaybackSession(
        sessionId: sessionId,
        attemptId: request['playback_attempt_id'] as String,
        installationId: installation,
        itemId: itemId,
        plan: plan,
        startBody: request,
        mediaSource: source,
        channelCeilingsByCodec: channelCeilingsByCodec,
      )..resolution = resolution,
    );
    _notePlaying(client, itemId, resolution, source);
    return resolution;
  }

  /// Tells the items API which file [itemId] plays, so the player's extras
  /// (skip markers) come from that file, and a series' track choice is
  /// remembered with its track map.
  static void _notePlaying(
    SiloMediaServerClient client,
    String itemId,
    StreamResolutionResult resolution,
    Map<String, dynamic>? source,
  ) {
    final fileId = resolution.mediaSourceId;
    if (fileId.isEmpty || itemId.isEmpty) return;
    final ticks = source?['RunTimeTicks'];
    client.itemsApi.notePlayingFile(
      itemId,
      fileId,
      runTimeSeconds: ticks is int && ticks > 0 ? ticksToSeconds(ticks) : null,
      source: source,
    );
  }

  /// How long an interrupted replan is retried with the same request id.
  static const replanRetryBudget = Duration(seconds: 30);

  /// A stream Moonfin got from Silo whose session is live and still plays
  /// it.
  @override
  bool canReplan(StreamResolutionResult current) {
    final session = _sessions.sessionOf(current);
    return session != null &&
        !session.ended &&
        identical(session.resolution, current);
  }

  /// A new plan for [current]'s session (`POST /playback/{sid}/replan`),
  /// for the [ReplanRequest.reason]:
  ///
  /// - `seek`: `seek_reanchor`, a remux reopened at the position.
  /// - `trackChange`: `track_change`.
  /// - `qualityChange`: `quality_change` with the new ceiling, or none. Silo
  ///   picks the rung that fits it (`quality_preference` stays `auto`, which
  ///   a quality change must still name).
  /// - `failure`: `failure_recovery`, with the failed plan's attempt key
  ///   added to the keys Silo must not hand back.
  ///
  /// The request echoes the session's identity and the current plan
  /// (`failed_plan_id`, `plan_attempt_key`, `selected_tracks` exactly as the
  /// plan has them). Capabilities and context are rebuilt from
  /// [ReplanRequest.deviceProfile] when one is passed (so a codec the player
  /// vetoed since the start is no longer offered), otherwise the start's are
  /// resent. After [ReplanRequest.sourceVideoDecodeFailed], the original file
  /// and progressive delivery are offered as unsupported and the source's
  /// video codec is dropped, so Silo re-encodes the video instead of handing
  /// the same bitstream back. A version the viewer picked stays picked: Silo
  /// keeps the start's `allow_alternate_versions: false` for every replan.
  /// Interrupted requests are resent with the same id. A terminal answer is
  /// a [PlaybackRefusedException], as is a session an administrator ended
  /// (`410`), which must not be started again. Other refusals (`404`: the
  /// session expired or the server restarted) throw, and the manager starts
  /// a new session.
  @override
  Future<StreamResolutionResult> replan(
    dynamic mediaItem,
    StreamResolutionResult current,
    ReplanRequest request,
  ) async {
    final session = _sessions.sessionOf(current);
    if (session == null || session.ended) {
      throw StateError('No live Silo session for ${current.playSessionId}');
    }
    final newSubtitle = await _newSubtitle(session, request);
    if (session.ended) {
      throw StateError('No live Silo session for ${current.playSessionId}');
    }
    final client = _silo;
    final plan = session.plan;
    final failure = request.reason == ReplanReason.failure;
    final key = plan['plan_attempt_key'];
    if (failure && key is String && !session.attemptedPlanKeys.contains(key)) {
      session.attemptedPlanKeys.add(key);
      if (session.attemptedPlanKeys.length > 16) {
        session.attemptedPlanKeys.removeAt(0);
      }
    }
    if (failure) session.recoveries++;
    if (request.reason == ReplanReason.qualityChange) {
      session.bandwidthCapKbps = _kbps(request.maxStreamingBitrate);
      session.manualQuality = !request.enableDirectPlay;
    }
    final start = session.startBody;
    // As at the start: a replan that asks for a server stream (a quality
    // change, a Dolby Vision transcode) offers no profile 7 conversion or
    // profile 8 base layer of the player's own, which would win it the
    // original file again. A picked
    // quality holds through later replans (a track change, a seek) until the
    // viewer goes back to automatic.
    final offersTransforms = request.enableDirectPlay && !session.manualQuality;
    final environment = _environment();
    final List<dynamic> clientFeatures;
    dynamic clientCapabilities;
    dynamic clientPlaybackContext;
    if (request.deviceProfile != null) {
      final translated = siloCapabilitiesFromDeviceProfile(
        request.deviceProfile!,
        traits: offersTransforms
            ? environment.traits
            : environment.traits.withoutOwnDolbyVisionHandling(),
        channelCeilingsByCodec: session.channelCeilingsByCodec,
      );
      clientFeatures = translated.clientFeatures;
      clientCapabilities = translated.clientCapabilities;
      clientPlaybackContext = siloPlaybackContext(
        environment: environment,
        appVersion: client.deviceInfo.appVersion,
        capabilities: translated,
      );
    } else {
      clientFeatures = offersTransforms
          ? start['client_features'] as List
          : [
              for (final feature in start['client_features'] as List)
                if (feature != siloFeatureClientVideoTransforms) feature,
            ];
      clientCapabilities = start['client_capabilities'];
      clientPlaybackContext = offersTransforms
          ? start['client_playback_context']
          : _withoutClientDolbyVision(start['client_playback_context']);
    }
    if (request.sourceVideoDecodeFailed) {
      final failedVideoCodec = _sourceVideoCodec(current, session.mediaSource);
      if (failedVideoCodec != null) {
        _decodeFailedVideo[session.itemId] = failedVideoCodec;
      }
      final constrained = _avoidSourceVideo(
        capabilities: clientCapabilities,
        context: clientPlaybackContext,
        failedVideoCodec: failedVideoCodec,
      );
      clientCapabilities = constrained.capabilities;
      clientPlaybackContext = constrained.context;
    }
    final body = <String, dynamic>{
      'protocol_version': 3,
      'client_features': clientFeatures,
      'operation': _operation(request.reason),
      'playback_attempt_id': session.attemptId,
      'replan_request_id': siloNewUuid(),
      'failed_plan_id': plan['plan_id'],
      'plan_attempt_id': session.planAttemptId,
      'plan_attempt_key': key,
      'attempted_plan_keys': [...session.attemptedPlanKeys],
      'attempt_count': failure ? session.recoveries.clamp(1, 8) : 1,
      'quality_preference': start['quality_preference'] ?? 'auto',
      'position_seconds': siloStartPosition(
        request.position.inMicroseconds * 10,
      ),
      'metered': start['metered'] ?? false,
      'selected_tracks': _replanTracks(session, request, newSubtitle),
      'client_capabilities': clientCapabilities,
      'client_playback_context': clientPlaybackContext,
      'installation_id': session.installationId,
      if (failure) 'failure': const {'classification': 'playback_error'},
      'bandwidth_cap_kbps': ?session.bandwidthCapKbps,
    };

    final Map<String, dynamic> decision;
    try {
      decision = await _replan(client.playbackApi, session.sessionId, body);
    } catch (error) {
      if (SiloPlaybackApi.isEndedByServer(error)) {
        // Silo recorded the play when it ended the session.
        session.ended = true;
        client.notePlaybackEnded(session.itemId);
        _sessions.noteEnded(session);
        throw siloEndedOnServerRefusal;
      }
      if (SiloPlaybackApi.isSessionGone(error) ||
          SiloPlaybackApi.isInstallationChanged(error)) {
        session.ended = true;
        _sessions.noteEnded(session);
      }
      rethrow;
    }

    final next = (decision['playback_plan'] as Map?)?.cast<String, dynamic>();
    if (decision['outcome'] != 'playable' || next == null) {
      throw siloRefusal(decision);
    }
    final source = await _sourceOfPlan(
      next,
      itemId: session.itemId,
      knownId: siloIdOf(session.mediaSource?['Id']),
      known: session.mediaSource,
    );
    final resolution = siloPlanToResolution(
      plan: next,
      sessionId: session.sessionId,
      baseUrl: client.baseUrl,
      mediaSource: source,
      directPlayRequested: request.enableDirectPlay,
      auth: await _streamAuth(client),
      tokenInEveryUrl: !_environment().traits.sendsRequestHeaders,
      referenceOnly: _environment().traits.authorizesByStreamReference,
      requestedSubtitleStreamIndex: request.subtitleStreamIndex,
    );
    session
      ..plan = next
      ..mediaSource = source
      ..planAttemptId = siloNewUuid()
      ..resolution = resolution;
    _notePlaying(client, session.itemId, resolution, source);
    return resolution;
  }

  static String _operation(ReplanReason reason) => switch (reason) {
    ReplanReason.seek => 'seek_reanchor',
    ReplanReason.trackChange => 'track_change',
    ReplanReason.qualityChange => 'quality_change',
    ReplanReason.failure => 'failure_recovery',
  };

  /// [capabilities] and [context] for a device that failed to decode the
  /// source's video: `original_http` and `progressive` are marked
  /// unsupported, and [failedVideoCodec] is dropped (unless it is `h264`,
  /// the transcode target, or no other HLS video codec would remain) so Silo
  /// re-encodes the video instead of copying the same bitstream into a remux.
  static ({dynamic capabilities, dynamic context}) _avoidSourceVideo({
    required dynamic capabilities,
    required dynamic context,
    String? failedVideoCodec,
  }) {
    final nextCapabilities = capabilities is Map
        ? Map<String, dynamic>.from(capabilities)
        : capabilities;
    final nextContext = context is Map
        ? Map<String, dynamic>.from(context)
        : context;

    final rawDeliveries = nextContext is Map ? nextContext['deliveries'] : null;
    final deliveries = rawDeliveries is Map
        ? {
            for (final entry in rawDeliveries.entries)
              entry.key: entry.value is Map
                  ? Map<String, dynamic>.from(entry.value as Map)
                  : entry.value,
          }
        : null;
    if (deliveries != null && nextContext is Map) {
      nextContext['deliveries'] = deliveries;
    }

    void disableDelivery(String key, String reason) {
      final delivery = deliveries?[key];
      if (delivery is Map<String, dynamic>) {
        delivery['supported_on_device'] = false;
        delivery['failure_reason'] = reason;
      }
    }

    disableDelivery(siloDeliveryOriginal, 'direct_play_disabled');
    disableDelivery(siloDeliveryProgressive, 'direct_stream_disabled');
    final drop = failedVideoCodec?.trim().toLowerCase();
    if (drop != null && drop.isNotEmpty && drop != 'h264') {
      final hls = deliveries?[siloDeliveryHls];
      final hlsCodecs = hls is Map<String, dynamic>
          ? hls['video_codecs']
          : null;
      final filteredHls = hlsCodecs is List
          ? [
              for (final c in hlsCodecs)
                if ('$c'.toLowerCase() != drop) c,
            ]
          : null;
      if (filteredHls == null || filteredHls.isNotEmpty) {
        if (hls is Map<String, dynamic> && filteredHls != null) {
          hls['video_codecs'] = filteredHls;
        }
        if (nextCapabilities is Map<String, dynamic>) {
          for (final field in const [
            'codecs_video',
            'codecs_video_hardware',
          ]) {
            final list = nextCapabilities[field];
            if (list is List) {
              final filtered = [
                for (final c in list)
                  if ('$c'.toLowerCase() != drop) c,
              ];
              if (filtered.isNotEmpty) {
                nextCapabilities[field] = filtered;
              }
            }
          }
        }
      }
    }

    return (capabilities: nextCapabilities, context: nextContext);
  }

  static String? _sourceVideoCodec(
    StreamResolutionResult current,
    Map<String, dynamic>? mediaSource,
  ) =>
      _videoCodecFromStreams(current.mediaStreams) ??
      _videoCodecFromStreams(
        mediaSource?['MediaStreams'] is List
            ? (mediaSource!['MediaStreams'] as List).whereType<Map>()
            : const <Map>[],
      );

  static String? _videoCodecFromStreams(Iterable<Map> streams) {
    for (final stream in streams) {
      if (stream['Type'] == 'Video') {
        final codec = (stream['Codec'] as String?)?.trim().toLowerCase();
        if (codec != null && codec.isNotEmpty) return codec;
      }
    }
    return null;
  }

  /// [context] with no client transformation and no profile 8 base layer
  /// claim on any delivery.
  static dynamic _withoutClientDolbyVision(dynamic context) {
    if (context is! Map) return context;
    final copy = Map<String, dynamic>.from(context);
    final deliveries = copy['deliveries'];
    if (deliveries is Map) {
      copy['deliveries'] = {
        for (final entry in deliveries.entries)
          entry.key: entry.value is Map
              ? {
                  ...(entry.value as Map).cast<String, dynamic>(),
                  'transformations': const <Map<String, dynamic>>[],
                  if ((entry.value as Map)['validated_claims'] is List)
                    'validated_claims': [
                      for (final claim
                          in (entry.value as Map)['validated_claims'] as List)
                        if (claim != siloClaimDolbyVision8BaseLayer) claim,
                    ],
                }
              : entry.value,
      };
    }
    return copy;
  }

  /// The tracks a replan asks for: the plan's, and for a track change the
  /// audio and subtitle Moonfin picked.
  ///
  /// Moonfin's stream index becomes Silo's identity through the version's
  /// track map: `file:<file id>:audio:<ordinal>` and the ordinal as
  /// `index`, which Silo checks agree. An index that is no audio track of
  /// the file keeps the plan's. On the original file the player changes
  /// track itself (the plan claims `client_selected_audio_track_v1`), so the
  /// new plan is the same route. A remux or transcode carries only the
  /// chosen track, so Silo makes a new stream with the new one.
  Map<String, dynamic> _replanTracks(
    SiloPlaybackSession session,
    ReplanRequest request,
    int? newSubtitle,
  ) {
    final tracks = _selectedTracks(session.plan);
    if (request.reason != ReplanReason.trackChange) return tracks;
    final fileId = '${session.plan['effective_media_file_id']}';
    final audio = siloTrackIdentity(
      session.mediaSource,
      request.audioStreamIndex,
      SiloTrackKind.audio,
      fileId: fileId,
    );
    if (audio != null) tracks['audio'] = audio;
    // -1 is off, which a track change says by leaving the subtitle out. An
    // index Silo knows (the file's own, or a downloaded one)
    // is named, and anything else keeps the plan's.
    final subtitle = request.subtitleStreamIndex;
    if (subtitle == -1) {
      tracks.remove('subtitle');
    } else if (subtitle != null) {
      final combined = newSubtitle ?? _planSubtitle(session, subtitle);
      if (combined != null) {
        tracks['subtitle'] = {
          'id': 'file:$fileId:subtitle:$combined',
          'index': combined,
        };
      }
    }
    return tracks;
  }

  /// Silo's combined index of subtitle [index] in the session's plan.
  static int? _planSubtitle(SiloPlaybackSession session, int index) =>
      siloSubtitleIndexByCombined(session.plan, session.mediaSource).entries
          .where((e) => e.value == index)
          .map((e) => e.key)
          .firstOrNull;

  /// Silo's combined index of the subtitle [request] picks when it was
  /// downloaded while [session] plays, so its plan doesn't list it yet.
  Future<int?> _newSubtitle(
    SiloPlaybackSession session,
    ReplanRequest request,
  ) async {
    final index = request.subtitleStreamIndex;
    if (request.reason != ReplanReason.trackChange ||
        index == null ||
        index < 0 ||
        _planSubtitle(session, index) != null) {
      return null;
    }
    final fileId = siloIdOf(session.mediaSource?['Id']);
    final at = index - siloNextStreamIndex(session.mediaSource);
    if (fileId == null ||
        at < 0 ||
        fileId != siloIdOf(session.plan['effective_media_file_id'])) {
      return null;
    }
    final stored = await _silo.itemsApi.storedSubtitles(fileId);
    return at < stored.length
        ? siloSubtitleOrder(session.mediaSource).length + at
        : null;
  }

  /// The plan's `selected_tracks`, byte for byte: a seek is checked against
  /// them, and an absent subtitle would mean "off" to a track change.
  static Map<String, dynamic> _selectedTracks(Map<String, dynamic> plan) {
    final selected = plan['selected_tracks'];
    if (selected is! Map) return {};
    return {
      for (final kind in const ['audio', 'subtitle'])
        if (selected[kind] case final Map track)
          kind: Map<String, dynamic>.from(track),
    };
  }

  Future<Map<String, dynamic>> _replan(
    SiloPlaybackApi api,
    String sessionId,
    Map<String, dynamic> body,
  ) => siloSendWithRetries(
    () => api.replanPlayback(sessionId, body),
    budget: replanRetryBudget,
    retryable: SiloPlaybackApi.isRetryableReplanError,
    sleep: _sleep,
  );

  /// The credentials a stream opened now carries for as long as it plays.
  ///
  /// The player can't change them once it has opened the stream, so a token
  /// past half its life is refreshed first: the stream then keeps working
  /// for at least half a token lifetime (Silo's is an hour). A player that
  /// carries the token in its URLs (the web, a cast receiver) gets a nearly
  /// fresh one: anything past a tenth of its life is
  /// refreshed. A failed refresh keeps the current token, which the start
  /// just used.
  Future<SiloStreamAuth> _streamAuth(SiloMediaServerClient client) async {
    final tokens = client.session.tokens;
    final keep = _environment().traits.sendsRequestHeaders ? 0.5 : 0.9;
    if (tokens != null && tokens.refreshToken.isNotEmpty) {
      final left = tokens.expiresAt.difference(client.session.now.toUtc());
      if (left < tokens.lifetime * keep) {
        try {
          await client.refreshSession();
        } catch (_) {}
      }
    }
    return SiloStreamAuth(
      accessToken: client.session.accessToken ?? '',
      profileId: client.profileId,
      profileToken: client.profileToken,
    );
  }

  /// [current]'s URL and headers with the account's current token, for a
  /// stream of a session this resolver opened (see
  /// [StreamCredentialRefresher]).
  ///
  /// The app renews its token as its own requests go out (progress reports
  /// among them), so this mostly reads what is there. A token due for
  /// renewal is renewed here too, and with [refresh] (the server just
  /// refused it) it is renewed regardless. A failed renewal answers with the
  /// token there is.
  @override
  Future<StreamCredentials?> currentCredentials(
    StreamResolutionResult current, {
    bool refresh = false,
  }) async {
    final session = _sessions.sessionOf(current);
    final client = _client;
    if (session == null || session.ended || client is! SiloMediaServerClient) {
      return null;
    }
    if (refresh || client.session.needsRefresh) {
      try {
        await client.refreshSession();
      } catch (_) {}
    }
    final token = client.session.accessToken;
    if (token == null || token.isEmpty) return null;
    return siloRenewedCredentials(
      current,
      SiloStreamAuth(
        accessToken: token,
        profileId: client.profileId,
        profileToken: client.profileToken,
      ),
      expiresAt: client.session.tokens?.expiresAt,
    );
  }

  /// The server's playback capabilities, when it plays.
  Future<SiloPlaybackCapabilities> _playable(
    SiloPlaybackApi api, {
    bool refresh = false,
  }) async {
    final capabilities = await api.capabilities(refresh: refresh);
    if (!capabilities.playable) {
      throw PlaybackRefusedException(
        siloPlaybackUnavailableMessage,
        reason: capabilities.state ?? 'unavailable',
      );
    }
    return capabilities;
  }

  /// [_start], with Silo's `client_upgrade_required` (a server that no
  /// longer speaks this protocol: `426` from the playback start, or the
  /// `410` tombstone of a retired API) as a refusal that says so.
  Future<Map<String, dynamic>> _startOrRefuse(
    SiloPlaybackApi api,
    Map<String, dynamic> body,
  ) async {
    try {
      return await _start(api, body);
    } on DioException catch (error) {
      if (isSiloClientUpgradeRequired(
        error.response?.statusCode,
        error.response?.data,
      )) {
        throw const PlaybackRefusedException(
          siloUpgradeRequiredMessage,
          reason: 'client_upgrade_required',
        );
      }
      rethrow;
    }
  }

  /// Sends [body] until Silo answers, resending it unchanged while the
  /// failure looks transient ([SiloPlaybackApi.isRetryableStartError]),
  /// within [startRetryBudget]. Silo keeps the decision under the attempt id
  /// and body, so a resend after a lost answer gets the same session.
  Future<Map<String, dynamic>> _start(
    SiloPlaybackApi api,
    Map<String, dynamic> body,
  ) => siloSendWithRetries(
    () => api.startPlayback(body),
    budget: startRetryBudget,
    retryable: SiloPlaybackApi.isRetryableStartError,
    sleep: _sleep,
  );

  /// The file to play: the version Moonfin names ([mediaSourceId]), else the
  /// item's default (its first `MediaSource`), with its track map. An item
  /// that arrived without full versions (a season list's episode) is read
  /// again, and a local extra plays the `file_id` it carries.
  Future<_SiloFile> _file(
    dynamic mediaItem,
    String itemId,
    String? mediaSourceId,
  ) async {
    final wanted = (mediaSourceId == null || mediaSourceId.isEmpty)
        ? null
        : mediaSourceId;
    final raw = _rawOf(mediaItem);
    final sources = _sourcesOf(raw);
    final source = _pick(sources, wanted);
    if (source != null && _hasTracks(source)) {
      return _SiloFile('${source['Id']}', source, sources);
    }
    try {
      final detail = await _silo.itemsApi.getItem(
        itemId,
        mediaSourceId: wanted,
      );
      final full = _sourcesOf(detail);
      final pick = _pick(full, wanted);
      if (pick != null) return _SiloFile('${pick['Id']}', pick, full);
    } catch (_) {
      // An extra has no catalog page of its own, and its file id is enough.
    }
    if (source != null) return _SiloFile('${source['Id']}', source, sources);
    if (wanted != null) return _SiloFile(wanted, null, sources);
    final silo = raw?[siloOriginalKey];
    final fileId = silo is Map ? siloIdOf(silo['file_id']) : null;
    if (fileId != null) return _SiloFile(fileId, null, sources);
    throw StateError('Silo item $itemId has no file to play');
  }

  /// The mapped source of the file [plan] plays. That is [known] (file
  /// [knownId]) unless Silo fell back to another version: then one of
  /// [sources] when it carries its tracks, else read from the item's detail.
  Future<Map<String, dynamic>?> _sourceOfPlan(
    Map<String, dynamic> plan, {
    required String itemId,
    required String? knownId,
    required Map<String, dynamic>? known,
    List<Map<String, dynamic>> sources = const [],
  }) async {
    final effective = siloIdOf(plan['effective_media_file_id']);
    if (effective == null || effective == knownId) return known;
    final listed = _pick(sources, effective);
    if (listed != null && _hasTracks(listed)) return listed;
    try {
      final detail = await _silo.itemsApi.getItem(
        itemId,
        mediaSourceId: effective,
      );
      return _pick(_sourcesOf(detail), effective) ?? listed ?? known;
    } catch (_) {
      return listed ?? known;
    }
  }

  static Map<String, dynamic>? _rawOf(dynamic item) {
    if (item is Map) return item.cast<String, dynamic>();
    try {
      final raw = (item as dynamic).rawData;
      if (raw is Map) return raw.cast<String, dynamic>();
    } catch (_) {}
    return null;
  }

  static List<Map<String, dynamic>> _sourcesOf(Map<String, dynamic>? item) => [
    for (final s in (item?['MediaSources'] as List?) ?? const [])
      if (s is Map) s.cast<String, dynamic>(),
  ];

  static Map<String, dynamic>? _pick(
    List<Map<String, dynamic>> sources,
    String? id,
  ) {
    if (sources.isEmpty) return null;
    if (id == null) return sources.first;
    for (final s in sources) {
      if ('${s['Id']}' == id) return s;
    }
    return null;
  }

  static bool _hasTracks(Map<String, dynamic> source) =>
      (source[siloTracksKey] as List?)?.isNotEmpty ?? false;

  /// Silo's audio ordinal for Moonfin's stream [index], when Moonfin picked
  /// one. Null leaves the choice to Silo (the series' or profile's
  /// preferred language).
  static int? _audioOrdinal(Map<String, dynamic>? source, int? index) {
    if (source == null || index == null || index < 0) return null;
    final track = siloTrackForStreamIndex(source, index);
    return track?.kind == SiloTrackKind.audio ? track!.ordinal : null;
  }

  /// Moonfin's bitrate ceiling (bits per second) as Silo's
  /// `bandwidth_cap_kbps`, within the contract's 100 to 1,000,000.
  static int? _kbps(int? bitsPerSecond) {
    if (bitsPerSecond == null || bitsPerSecond <= 0) return null;
    return (bitsPerSecond / 1000).round().clamp(100, 1000000);
  }
}

class _SiloFile {
  const _SiloFile(this.fileId, this.source, this.sources);

  final String fileId;

  /// Whether Silo must play this version rather than another of the item:
  /// the item has others, and the viewer [picked] it or it isn't the
  /// default. Moonfin passes the version it last played on every
  /// re-resolve too, so an id alone doesn't say the viewer chose the
  /// default.
  bool pinned({required bool picked}) =>
      sources.length > 1 &&
      (picked || '${sources.first['Id']}' != fileId);

  /// Its mapped `MediaSource`, when Moonfin has one.
  final Map<String, dynamic>? source;

  /// Every version Moonfin knows of the item.
  final List<Map<String, dynamic>> sources;
}

/// Silo's identity for Moonfin's stream [index] of [kind] in a mapped
/// [source] (`{id: file:<file>:<kind>:<ordinal>, index: <ordinal>}`), or
/// null when the index is no such track of it.
Map<String, dynamic>? siloTrackIdentity(
  Map<String, dynamic>? source,
  int? index,
  SiloTrackKind kind, {
  required String fileId,
}) {
  if (source == null || index == null || index < 0) return null;
  final track = siloTrackForStreamIndex(source, index);
  if (track == null || track.kind != kind) return null;
  return {
    'id': 'file:$fileId:${kind.name}:${track.ordinal}',
    'index': track.ordinal,
  };
}

/// Where Silo should start, in seconds.
///
/// Omitting `start_position` asks Silo to pick (its resume point for the
/// item), but Moonfin always knows: its resume prompt, the Resume and Play
/// buttons and the resume setting pass a position, and no position means
/// the start (Play from the beginning, the next episode). So it's sent
/// every time, `0` for the start, as the contract's "start over". A
/// re-resolve passes the current position. Clamped to the contract's
/// bounds (0 to a year).
double siloStartPosition(int? startTimeTicks) {
  if (startTimeTicks == null || startTimeTicks <= 0) return 0;
  final seconds = ticksToSeconds(startTimeTicks);
  return seconds > 31536000 ? 31536000 : seconds;
}

/// What the player shows when Silo decides not to play: Silo's
/// own `terminal.message` (for example *"This file can't be read. Replace
/// it and scan the library again."* for `source_unreadable`), with its
/// reason and whether trying again could help. A terminal without words
/// names its reason.
PlaybackRefusedException siloRefusal(Map<String, dynamic> decision) {
  final terminal = (decision['terminal'] as Map?)?.cast<String, dynamic>();
  final reason = terminal?['reason'] as String? ?? '${decision['outcome']}';
  final message = (terminal?['message'] as String?)?.trim();
  return PlaybackRefusedException(
    message == null || message.isEmpty
        ? "Silo can't play this item ($reason)."
        : message,
    reason: reason,
    retryable: terminal?['retryable'] == true,
  );
}

/// Shown when an administrator ended the session (`410`): the player
/// leaves playback and doesn't start it again by itself.
const siloEndedOnServerMessage = 'Playback was ended on the Silo server.';

/// An administrator ended the session (`410 playback_session_ended`): the
/// player stops and must not start it again.
const siloEndedOnServerRefusal = PlaybackRefusedException(
  siloEndedOnServerMessage,
  reason: PlaybackRefusedException.sessionEndedReason,
);

/// Shown when the server has playback switched off for this account.
const siloPlaybackUnavailableMessage =
    "Playback isn't available on this Silo server.";

/// Shown when Silo answers `426` or `410 client_upgrade_required`: it no
/// longer speaks the playback protocol or API this build does.
const siloUpgradeRequiredMessage =
    'This Silo server needs a newer version of Moonfin to play.';
