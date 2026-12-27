import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/models/aggregated_library.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../l10n/app_localizations.dart';
import '../../preference/user_preferences.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/platform_detection.dart';
import '../navigation/destinations.dart';
import 'adaptive/sf_symbol.dart';
import 'bounded_network_image.dart';
import 'focus/focusable_wrapper.dart';
import 'overlay_sheet.dart';
import 'shuffle_options_dialog.dart';

/// The TV and desktop layout is drawn on this canvas and scaled to fit.
const _kCanvas = Size(1600, 900);
const _kAmber = Color(0xFFF2C879);

/// Opens the shuffle that asks a few questions and then picks one title.
Future<void> showShuffleOverlay(BuildContext context) {
  final contentType = GetIt.instance<UserPreferences>().get(
    UserPreferences.shuffleContentType,
  );
  return showFocusRestoringDialog<void>(
    context: context,
    useSafeArea: false,
    barrierColor: AppColorScheme.scrim.withValues(alpha: 0.7),
    builder: (_) =>
        _ShufflePicker(presetType: shuffleTypeFromSetting(contentType)),
  );
}

class _ShufflePicker extends StatefulWidget {
  /// The type answer the shuffle setting gives, so the flow can skip it.
  final String? presetType;

  const _ShufflePicker({required this.presetType});

  @override
  State<_ShufflePicker> createState() => _ShufflePickerState();
}

class _Option {
  final String value;
  final String label;
  final String? hint;
  final IconData? icon;
  final String? imageUrl;

  const _Option(this.value, this.label, {this.hint, this.icon, this.imageUrl});
}

class _ShufflePickerState extends State<_ShufflePicker> {
  final _scope = FocusScopeNode(
    debugLabel: 'ShufflePicker',
    traversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
  );
  // Each question gets a fresh node, since a node handed from one tile to
  // the next never reports a focus change and the new tile never lights up.
  FocusNode _firstNode = FocusNode(debugLabel: 'ShufflePickerFirst');
  final _playNode = FocusNode(debugLabel: 'ShufflePickerPlay');
  final _retryNode = FocusNode(debugLabel: 'ShufflePickerRetry');

  ShuffleAnswers _answers = {};
  ShuffleStep? _step = ShuffleStep.type;
  bool _editing = false;
  bool _busy = false;
  bool _failed = false;
  int _request = 0;
  VoidCallback? _retry;
  ({int? movies, int? shows}) _typeCounts = (movies: null, shows: null);
  Map<String, List<ShuffleLibrary>>? _libraries;
  Future<Map<String, List<ShuffleLibrary>>>? _librariesFuture;
  final _genres = <String, List<ShuffleGenre>>{};
  ShufflePicks? _picks;
  int _pos = 0;

  bool get _isMobile => PlatformDetection.useMobileUi;
  MediaServerClient get _client => GetIt.instance<MediaServerClient>();

  @override
  void initState() {
    super.initState();
    _scope.onKeyEvent = _onKey;
    final preset = widget.presetType;
    if (preset != null) _answers = {ShuffleStep.type: preset};
    unawaited(
      fetchShuffleTypeCounts().then((counts) {
        if (mounted) setState(() => _typeCounts = counts);
      }),
    );
    if (preset == null) {
      // The first question doesn't need the libraries, so it shows at once
      // while they load.
      _librariesNow().then((_) {
        if (mounted) setState(() {});
      }, onError: (Object _) {});
    } else {
      _load(_librariesNow, (_) => _go(_firstOpenStep()));
    }
  }

  Future<Map<String, List<ShuffleLibrary>>> _librariesNow() {
    final cached = _libraries;
    if (cached != null) return Future.value(cached);
    return _librariesFuture ??= fetchShuffleLibraryChoices().then(
      (all) => _libraries = all,
      onError: (Object error, StackTrace stack) {
        _librariesFuture = null;
        Error.throwWithStackTrace(error, stack);
      },
    );
  }

  @override
  void dispose() {
    _scope.dispose();
    _firstNode.dispose();
    _playNode.dispose();
    _retryNode.dispose();
    super.dispose();
  }

  String _typeKey(String? type) => type ?? 'either';
  String _genreKey(ShuffleAnswers a) =>
      '${_typeKey(a[ShuffleStep.type])}|${a[ShuffleStep.library] ?? 'all'}';
  List<ShuffleLibrary> get _currentLibraries =>
      _libraries?[_typeKey(_answers[ShuffleStep.type])] ?? const [];
  bool _askLibrary(ShuffleAnswers a) =>
      (_libraries?[_typeKey(a[ShuffleStep.type])]?.length ?? 0) > 1;
  List<ShuffleStep> _steps(ShuffleAnswers a) =>
      shuffleSteps(a, askLibrary: _askLibrary(a));

  ShuffleStep _firstOpenStep() {
    final steps = _steps(_answers);
    return steps.firstWhere(
      (s) => !_answers.containsKey(s),
      orElse: () => steps.first,
    );
  }

  bool get _atFirstQuestion =>
      _step != null && _steps(_answers).indexOf(_step!) <= 0;

  /// Runs [fetch] with the spinner up. Only the newest request applies its
  /// result, so a slow answer can't overwrite a later one.
  void _load<T>(Future<T> Function() fetch, void Function(T value) apply) {
    final id = ++_request;
    _retry = () => _load(fetch, apply);
    if (mounted) {
      setState(() {
        _busy = true;
        _failed = false;
      });
    }
    fetch().then(
      (value) {
        if (!mounted || id != _request) return;
        _busy = false;
        apply(value);
        setState(() {});
      },
      onError: (Object _) {
        if (!mounted || id != _request) return;
        setState(() {
          _busy = false;
          _failed = true;
        });
        _focusAfterBuild(_retryNode);
      },
    );
  }

  void _focusAfterBuild(FocusNode node) {
    // On a touch screen a focus ring on the first option reads as a choice.
    if (_isMobile) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && node.canRequestFocus) node.requestFocus();
    });
  }

  void _go(ShuffleStep step, {bool editing = false}) {
    final old = _firstNode;
    _firstNode = FocusNode(debugLabel: 'ShufflePickerFirst');
    WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
    setState(() {
      _step = step;
      _editing = editing;
      _failed = false;
    });
    _focusAfterBuild(_firstNode);
    if (step == ShuffleStep.genre) {
      final key = _genreKey(_answers);
      if (_genres.containsKey(key)) return;
      final type = _answers[ShuffleStep.type];
      final library = _answers[ShuffleStep.library];
      // Tiles show as soon as the names are in, and the backdrops fill in
      // when the slower sample lands.
      final sample = fetchShuffleGenreSample(type: type, libraryId: library);
      _load(() => fetchShuffleGenres(type: type, libraryId: library), (names) {
        _genres[key] = assignShuffleGenreArt(names, const []);
        _focusAfterBuild(_firstNode);
        sample.then((items) {
          if (mounted) {
            setState(() => _genres[key] = assignShuffleGenreArt(names, items));
          }
        });
      });
    }
  }

  void _answer(ShuffleStep step, String value) {
    if (_busy) return;
    final typeChanged =
        step == ShuffleStep.type && _answers[ShuffleStep.type] != value;
    final answers = shuffleAnswer(_answers, step, value);
    final editing = _editing && !typeChanged;
    if (step == ShuffleStep.type && _libraries == null) {
      _load(_librariesNow, (_) => _advance(answers, step, editing));
      return;
    }
    _advance(answers, step, editing);
  }

  void _advance(ShuffleAnswers answers, ShuffleStep step, bool editing) {
    _answers = answers;
    final next = shuffleNextStep(
      _steps(answers),
      answers,
      step,
      editing: editing,
    );
    if (next == null) {
      _showPick();
    } else {
      _go(next, editing: editing);
    }
  }

  void _showPick() {
    setState(() {
      _step = null;
      _editing = false;
      _picks = null;
      _pos = 0;
    });
    _load(() => fetchShufflePicks(_answers), (picks) {
      _picks = picks;
      _focusAfterBuild(_playNode);
    });
  }

  void _surprise() {
    if (_busy) return;
    final answers = Map<ShuffleStep, String>.of(_answers)
      ..putIfAbsent(ShuffleStep.type, () => 'either');
    void finish() {
      _answers = shuffleSurprise(answers, askLibrary: _askLibrary(answers));
      _showPick();
    }

    if (_libraries != null) {
      finish();
    } else {
      _load(_librariesNow, (_) => finish());
    }
  }

  /// Drops whatever is still loading, so its result never lands.
  void _cancelLoad() {
    _request++;
    _busy = false;
  }

  void _back() {
    final steps = _steps(_answers);
    if (_step == null) {
      _cancelLoad();
      _go(steps.last);
      return;
    }
    final index = steps.indexOf(_step!);
    if (index > 0) {
      _cancelLoad();
      _go(steps[index - 1]);
    } else {
      Navigator.of(context).pop();
    }
  }

  void _startOver() {
    _cancelLoad();
    final preset = widget.presetType;
    _answers = preset == null ? {} : {ShuffleStep.type: preset};
    _picks = null;
    _go(_firstOpenStep());
  }

  void _reroll() {
    final picks = _picks;
    if (picks == null || _busy) return;
    if (_pos + 1 < picks.matches.length) {
      setState(() => _pos++);
      return;
    }
    final currentId = picks.matches.isEmpty ? null : picks.matches[_pos].id;
    _load(() => fetchShufflePicks(_answers), (next) {
      final matches = List<AggregatedItem>.of(next.matches);
      if (matches.length > 1 && matches.first.id == currentId) {
        matches.add(matches.removeAt(0));
      }
      _picks = ShufflePicks(
        matches,
        next.total,
        next.relaxed,
        next.startedSeries,
      );
      _pos = 0;
      _focusAfterBuild(_playNode);
    });
  }

  void _leaveTo(String destination) {
    final router = GoRouter.of(context);
    Navigator.of(context, rootNavigator: true).pop();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      router.push(destination);
    });
  }

  void _play(AggregatedItem item) => _leaveTo(
    Destinations.item(item.id, serverId: item.serverId, autoPlay: true),
  );

  void _moreInfo(AggregatedItem item) => _leaveTo(
    Destinations.itemOrPhoto(
      item.id,
      serverId: item.serverId,
      type: item.type,
      channelId: item.channelId,
    ),
  );

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (!event.logicalKey.isBackKey || _atFirstQuestion) {
      return KeyEventResult.ignored;
    }
    if (event is KeyDownEvent) {
      // Android follows a remote Back with popRoute, which would close the
      // dialog instead of going back a question.
      DialogBackSuppressor.markDismissed();
      _back();
    }
    return KeyEventResult.handled;
  }

  String _answerLabel(AppLocalizations l10n, ShuffleStep step, String value) =>
      switch ((step, value)) {
        (ShuffleStep.type, 'movie') => l10n.shufflePickMovie,
        (ShuffleStep.type, 'show') => l10n.shufflePickShow,
        (ShuffleStep.type, _) => l10n.shufflePickMovieOrShow,
        (ShuffleStep.library, 'all') => l10n.shufflePickAllLibraries,
        (ShuffleStep.library, _) =>
          _currentLibraries
                  .where((l) => l.library.id == value)
                  .firstOrNull
                  ?.library
                  .name ??
              value,
        (ShuffleStep.genre, 'any') => l10n.shufflePickAnyGenre,
        (ShuffleStep.genre, _) => value,
        (ShuffleStep.time, 'short') => l10n.shufflePickTimeShort,
        (ShuffleStep.time, 'normal') => l10n.shufflePickTimeNormal,
        (ShuffleStep.time, 'long') => l10n.shufflePickTimeLong,
        (ShuffleStep.time, _) => l10n.shufflePickAnyLength,
        (ShuffleStep.seen, 'new') => l10n.shufflePickSomethingNew,
        (ShuffleStep.seen, 'rewatch') => l10n.shufflePickRewatch,
        (ShuffleStep.seen, _) => l10n.shufflePickSeenOrNot,
        (ShuffleStep.progress, 'new') => l10n.shufflePickSomethingNew,
        (ShuffleStep.progress, 'started') => l10n.shufflePickKeepWatching,
        (ShuffleStep.progress, _) => l10n.shufflePickNewOrStarted,
      };

  IconData _answerIcon(ShuffleStep step, String value) =>
      switch ((step, value)) {
        (ShuffleStep.type, 'movie') => Icons.movie_outlined,
        (ShuffleStep.type, 'show') => Icons.tv_rounded,
        (ShuffleStep.type, _) => Icons.shuffle_rounded,
        (ShuffleStep.library, _) => Icons.grid_view_rounded,
        (ShuffleStep.genre, _) => Icons.sell_outlined,
        (ShuffleStep.time, _) => Icons.schedule_rounded,
        (ShuffleStep.seen, 'rewatch') => Icons.replay_rounded,
        (ShuffleStep.seen, _) => Icons.auto_awesome_outlined,
        (ShuffleStep.progress, _) => Icons.play_circle_outline_rounded,
      };

  (String, String) _question(
    AppLocalizations l10n,
    ShuffleStep step,
  ) => switch (step) {
    ShuffleStep.type => (l10n.shufflePickTypeTitle, l10n.shufflePickTypeSub),
    ShuffleStep.library => (
      l10n.shufflePickLibraryTitle,
      switch (_answers[ShuffleStep.type]) {
        'movie' => l10n.shufflePickLibrarySubMovies,
        'show' => l10n.shufflePickLibrarySubShows,
        _ => l10n.shufflePickLibrarySubBoth,
      },
    ),
    ShuffleStep.genre => (l10n.shufflePickGenreTitle, l10n.shufflePickGenreSub),
    ShuffleStep.time => (l10n.shufflePickTimeTitle, l10n.shufflePickTimeSub),
    ShuffleStep.seen => (l10n.shufflePickSeenTitle, l10n.shufflePickSeenSub),
    ShuffleStep.progress => (
      l10n.shufflePickProgressTitle,
      l10n.shufflePickProgressSub,
    ),
  };

  String _countHint(AppLocalizations l10n, String? type, int? count) {
    if (count == null) return '';
    return switch (type) {
      'movie' => l10n.shufflePickMovieCount(count),
      'show' => l10n.shufflePickShowCount(count),
      _ => l10n.shufflePickTitleCount(count),
    };
  }

  List<_Option> _options(AppLocalizations l10n, ShuffleStep step) {
    switch (step) {
      case ShuffleStep.type:
        final movies = _typeCounts.movies;
        final shows = _typeCounts.shows;
        return [
          _Option(
            'movie',
            l10n.shufflePickMovie,
            hint: _countHint(l10n, 'movie', movies),
            icon: Icons.movie_outlined,
          ),
          _Option(
            'show',
            l10n.shufflePickShow,
            hint: _countHint(l10n, 'show', shows),
            icon: Icons.tv_rounded,
          ),
          _Option(
            'either',
            l10n.shufflePickEither,
            hint: l10n.shufflePickAnythingGoes,
            icon: Icons.shuffle_rounded,
          ),
        ];
      case ShuffleStep.library:
        final type = _answers[ShuffleStep.type];
        return [
          _Option(
            'all',
            l10n.shufflePickAllLibraries,
            hint: _currentLibraries.map((l) => l.library.name).join(', '),
            icon: Icons.grid_view_rounded,
          ),
          for (final choice in _currentLibraries)
            _Option(
              choice.library.id,
              choice.library.name,
              hint: _countHint(l10n, type, choice.count),
              imageUrl: _libraryUrl(choice.library),
            ),
        ];
      case ShuffleStep.genre:
        return [
          _Option('any', l10n.shufflePickAnyGenre, icon: Icons.sell_outlined),
          for (final genre in _genres[_genreKey(_answers)] ?? const [])
            _Option(
              genre.name,
              genre.name,
              imageUrl: genre.art == null
                  ? null
                  : _backdropUrl(genre.art!, 640),
            ),
        ];
      case ShuffleStep.time:
        return [
          _Option(
            'short',
            l10n.shufflePickTimeShort,
            hint: l10n.shufflePickTimeShortHint,
            icon: Icons.bolt_rounded,
          ),
          _Option(
            'normal',
            l10n.shufflePickTimeNormal,
            hint: l10n.shufflePickTimeNormalHint,
            icon: Icons.schedule_rounded,
          ),
          _Option(
            'long',
            l10n.shufflePickTimeLong,
            hint: l10n.shufflePickTimeLongHint,
            icon: Icons.bedtime_outlined,
          ),
          _Option(
            'any',
            l10n.shufflePickDoesntMatter,
            hint: l10n.shufflePickAnyLength,
            icon: Icons.all_inclusive_rounded,
          ),
        ];
      case ShuffleStep.seen:
        return [
          _Option(
            'new',
            l10n.shufflePickSomethingNew,
            hint: l10n.shufflePickSomethingNewHint,
            icon: Icons.auto_awesome_outlined,
          ),
          _Option(
            'rewatch',
            l10n.shufflePickRewatch,
            hint: l10n.shufflePickRewatchHint,
            icon: Icons.replay_rounded,
          ),
          _Option(
            'either',
            l10n.shufflePickEither,
            hint: l10n.shufflePickDoesntMatter,
            icon: Icons.shuffle_rounded,
          ),
        ];
      case ShuffleStep.progress:
        return [
          _Option(
            'new',
            l10n.shufflePickStartNew,
            hint: l10n.shufflePickStartNewHint,
            icon: Icons.auto_awesome_outlined,
          ),
          _Option(
            'started',
            l10n.shufflePickKeepWatching,
            hint: l10n.shufflePickKeepWatchingHint,
            icon: Icons.play_circle_outline_rounded,
          ),
          _Option(
            'either',
            l10n.shufflePickEither,
            hint: l10n.shufflePickDoesntMatter,
            icon: Icons.shuffle_rounded,
          ),
        ];
    }
  }

  String _relaxedNote(AppLocalizations l10n, List<ShuffleStep> relaxed) {
    final names = [
      for (final step in relaxed)
        switch (step) {
          ShuffleStep.seen => l10n.shufflePickRelaxSeen,
          ShuffleStep.progress => l10n.shufflePickRelaxProgress,
          ShuffleStep.time => l10n.shufflePickRelaxTime,
          ShuffleStep.genre => l10n.shufflePickRelaxGenre,
          _ => l10n.shufflePickRelaxLibrary,
        },
    ];
    final list = names.reduce(l10n.shufflePickAnd);
    return l10n.shufflePickRelaxed(names.length, list);
  }

  String? _backdropUrl(AggregatedItem item, int width) {
    final api = _client.imageApi;
    if (item.backdropImageTags.isNotEmpty) {
      return api.getBackdropImageUrl(
        item.id,
        maxWidth: width,
        tag: item.backdropImageTags.first,
      );
    }
    final parentId = item.parentBackdropItemId;
    if (parentId != null && item.parentBackdropImageTags.isNotEmpty) {
      return api.getBackdropImageUrl(
        parentId,
        maxWidth: width,
        tag: item.parentBackdropImageTags.first,
      );
    }
    return null;
  }

  String? _posterUrl(AggregatedItem item, int height) {
    final tag = item.primaryImageTag;
    if (tag == null) return null;
    return _client.imageApi.getPrimaryImageUrl(
      item.id,
      maxHeight: height,
      tag: tag,
    );
  }

  String? _libraryUrl(AggregatedLibrary library) {
    final tag = library.imageTags?['Primary'] as String?;
    if (tag == null) return null;
    final client =
        GetIt.instance<MediaServerClientFactory>().getClientIfExists(
          library.serverId,
        ) ??
        _client;
    return client.imageApi.getPrimaryImageUrl(
      library.imageItemId ?? library.id,
      maxWidth: 480,
      tag: tag,
    );
  }

  TextStyle _text(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
    double? spacing,
  }) => (Theme.of(context).textTheme.bodyMedium ?? const TextStyle()).copyWith(
    fontSize: size,
    fontWeight: weight,
    color: color ?? AppColorScheme.onSurface,
    height: height,
    letterSpacing: spacing,
  );

  Color get _muted => AppColorScheme.onSurface.withValues(alpha: 0.66);

  // Some themes use a see-through background, and Home would show through it.
  Color get _background => AppColorScheme.background.withValues(alpha: 1);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final picks = _picks;
    // A reroll keeps the current pick up while the next batch loads.
    final pick = _step == null && picks != null && picks.matches.isNotEmpty
        ? picks.matches[_pos]
        : null;

    final Widget content;
    if (_isMobile) {
      content = Container(
        color: _background,
        child: pick != null
            ? _phonePick(l10n, pick)
            : SafeArea(child: _phoneQuestion(l10n)),
      );
    } else {
      final panel = SizedBox.fromSize(
        size: _kCanvas,
        child: ClipRRect(
          borderRadius: AppRadius.circular(28),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: _background,
              borderRadius: AppRadius.circular(28),
              border: Border.all(
                color: AppColorScheme.onSurface.withValues(alpha: 0.16),
              ),
            ),
            child: pick != null ? _tvPick(l10n, pick) : _tvQuestion(l10n),
          ),
        ),
      );
      content = SafeArea(
        minimum: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints.loose(_kCanvas),
            child: FittedBox(child: panel),
          ),
        ),
      );
    }

    return PopScope(
      canPop: _atFirstQuestion,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Material(
        type: MaterialType.transparency,
        child: FocusScope(node: _scope, autofocus: true, child: content),
      ),
    );
  }

  /// The spinner, error or empty state that stands in for options or a pick.
  Widget? _status(AppLocalizations l10n, {required bool tv}) {
    if (_busy) return const Center(child: CircularProgressIndicator());
    if (_failed) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.shufflePickLoadFailed,
              textAlign: TextAlign.center,
              style: _text(tv ? 24 : 16, color: _muted),
            ),
            SizedBox(height: tv ? 24 : 16),
            _button(
              l10n.retry,
              Icons.refresh_rounded,
              () => _retry?.call(),
              tv: tv,
              focusNode: _retryNode,
            ),
          ],
        ),
      );
    }
    return null;
  }

  Widget _pill({required bool tv}) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tv ? 18 : 12,
        vertical: tv ? 9 : 6,
      ),
      decoration: BoxDecoration(
        color: AppColorScheme.scrim.withValues(alpha: 0.34),
        borderRadius: AppRadius.circular(999),
        border: Border.all(
          color: AppColorScheme.onSurface.withValues(alpha: 0.22),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AdaptiveIcon(
            Symbols.featured_seasonal_and_gifts_rounded,
            size: tv ? 20 : 14,
            color: AppColorScheme.accent,
          ),
          SizedBox(width: tv ? 8 : 6),
          Text(
            l10n.shufflePickBadge,
            style: _text(tv ? 16 : 12, weight: FontWeight.w700, spacing: 1.2),
          ),
        ],
      ),
    );
  }

  Widget _bars(List<ShuffleStep> steps, int current, {required bool tv}) => Row(
    children: [
      for (var n = 0; n < steps.length; n++) ...[
        if (n > 0) SizedBox(width: tv ? 8 : 4),
        Expanded(
          child: Container(
            height: tv ? 6 : 4,
            decoration: BoxDecoration(
              color: n < current
                  ? AppColorScheme.accent
                  : n == current
                  ? AppColorScheme.onSurface
                  : AppColorScheme.onSurface.withValues(alpha: 0.18),
              borderRadius: AppRadius.circular(3),
            ),
          ),
        ),
      ],
    ],
  );

  Widget _button(
    String label,
    IconData icon,
    VoidCallback onPressed, {
    required bool tv,
    bool primary = false,
    bool expand = false,
    FocusNode? focusNode,
  }) {
    final foreground = primary
        ? AppColorScheme.onAccent
        : AppColorScheme.onSurface;
    return FocusableWrapper(
      focusNode: focusNode,
      onSelect: onPressed,
      borderRadius: tv ? 18 : 14,
      highlightOnHover: true,
      semanticLabel: label,
      child: Container(
        height: tv ? 68 : 52,
        padding: EdgeInsets.symmetric(horizontal: tv ? 30 : 18),
        decoration: BoxDecoration(
          color: primary
              ? AppColorScheme.accent
              : AppColorScheme.onSurface.withValues(alpha: 0.1),
          borderRadius: AppRadius.circular(tv ? 18 : 14),
        ),
        child: Row(
          mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AdaptiveIcon(icon, size: tv ? 28 : 20, color: foreground),
            SizedBox(width: tv ? 12 : 8),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _text(
                  tv ? 22 : 16,
                  weight: primary ? FontWeight.w700 : FontWeight.w600,
                  color: foreground,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// A rounded pill: an answer chip, or Start over in the accent color.
  Widget _pillButton(
    String label,
    VoidCallback onSelect, {
    required bool tv,
    IconData? icon,
    bool accent = false,
  }) {
    return FocusableWrapper(
      onSelect: onSelect,
      borderRadius: 999,
      highlightOnHover: true,
      semanticLabel: label,
      child: Container(
        height: tv ? 48 : 34,
        padding: EdgeInsets.symmetric(horizontal: tv ? 18 : 12),
        decoration: BoxDecoration(
          color: AppColorScheme.scrim.withValues(alpha: 0.5),
          borderRadius: AppRadius.circular(999),
          border: accent
              ? null
              : Border.all(
                  color: AppColorScheme.onSurface.withValues(alpha: 0.24),
                ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: tv ? 20 : 14),
              SizedBox(width: tv ? 8 : 6),
            ],
            Text(
              label,
              style: _text(
                tv ? 18 : 13,
                weight: accent ? FontWeight.w700 : FontWeight.w600,
                color: accent ? AppColorScheme.accent : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(
    AppLocalizations l10n,
    ShuffleStep step, {
    required bool tv,
    required bool editing,
  }) {
    final value = _answers[step]!;
    return _pillButton(
      _answerLabel(l10n, step, value),
      () => _go(step, editing: editing),
      tv: tv,
      icon: _answerIcon(step, value),
    );
  }

  Widget _image(String? url, {Widget? placeholder}) {
    final fallback =
        placeholder ??
        ColoredBox(color: AppColorScheme.onSurface.withValues(alpha: 0.08));
    if (url == null) return fallback;
    return BoundedNetworkImage(
      imageUrl: url,
      fadeInDuration: const Duration(milliseconds: 160),
      errorBuilder: (_, _, _) => fallback,
    );
  }

  /// The tile's fill, with a tint and a check on the answer already given,
  /// so it reads differently from focus.
  Widget _tileFill(
    Widget body,
    bool selected,
    double radius, {
    required bool tv,
  }) => ClipRRect(
    borderRadius: AppRadius.circular(radius),
    child: Stack(
      fit: StackFit.passthrough,
      children: [
        ColoredBox(
          color: selected
              ? AppColorScheme.accent.withValues(alpha: 0.2)
              : AppColorScheme.onSurface.withValues(alpha: 0.07),
          child: body,
        ),
        if (selected)
          Positioned(
            top: tv ? 14 : 10,
            right: tv ? 14 : 10,
            child: Container(
              width: tv ? 32 : 24,
              height: tv ? 32 : 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColorScheme.accent,
              ),
              child: Icon(
                Icons.check_rounded,
                size: tv ? 22 : 16,
                color: AppColorScheme.onAccent,
              ),
            ),
          ),
      ],
    ),
  );

  /// A tile with an icon or image, a label and a hint, used for every option.
  Widget _optionTile(
    _Option option,
    ShuffleStep step, {
    required bool tv,
    required bool first,
  }) {
    final selected = _answers[step] == option.value;
    final radius = tv ? 20.0 : 16.0;
    final Widget body;
    if (step == ShuffleStep.genre) {
      body = Stack(
        fit: StackFit.expand,
        children: [
          _image(option.imageUrl),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.88),
                  Colors.black.withValues(alpha: 0.2),
                ],
              ),
            ),
          ),
          if (option.icon != null)
            Positioned(
              top: tv ? 16 : 12,
              left: tv ? 18 : 12,
              child: Icon(
                option.icon,
                size: tv ? 28 : 22,
                color: AppColorScheme.accent,
              ),
            ),
          Positioned(
            left: tv ? 18 : 12,
            right: tv ? 18 : 12,
            bottom: tv ? 14 : 10,
            child: Text(
              option.label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: _text(
                tv ? 22 : 16,
                weight: FontWeight.w800,
                color: Colors.white,
                height: 1.1,
              ),
            ),
          ),
        ],
      );
    } else if (step == ShuffleStep.library && tv) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: option.imageUrl == null
                ? _iconBox(option.icon ?? Icons.video_library_outlined, tv: tv)
                : _image(option.imageUrl),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(
              option.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _text(22, weight: FontWeight.w700),
            ),
          ),
          if ((option.hint ?? '').isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Text(
                option.hint!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _text(17, color: _muted),
              ),
            ),
        ],
      );
    } else if (step == ShuffleStep.library) {
      body = Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            SizedBox(
              width: 124,
              height: 70,
              child: ClipRRect(
                borderRadius: AppRadius.circular(10),
                child: option.imageUrl == null
                    ? _iconBox(
                        option.icon ?? Icons.video_library_outlined,
                        tv: false,
                      )
                    : _image(option.imageUrl),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(child: _labelColumn(option, tv: false)),
          ],
        ),
      );
    } else if (tv) {
      body = Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(option.icon, size: 44, color: AppColorScheme.accent),
            const Spacer(),
            _labelColumn(option, tv: true),
          ],
        ),
      );
    } else {
      body = Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(option.icon, size: 24),
            const SizedBox(width: 14),
            Expanded(child: _labelColumn(option, tv: false)),
          ],
        ),
      );
    }

    return FocusableWrapper(
      focusNode: first ? _firstNode : null,
      onSelect: () => _answer(step, option.value),
      borderRadius: radius,
      autoScroll: true,
      highlightOnHover: true,
      semanticLabel: option.label,
      child: _tileFill(body, selected, radius, tv: tv),
    );
  }

  Widget _iconBox(IconData icon, {required bool tv}) => ColoredBox(
    color: AppColorScheme.onSurface.withValues(alpha: 0.1),
    child: Center(
      child: Icon(icon, size: tv ? 48 : 30, color: AppColorScheme.accent),
    ),
  );

  Widget _labelColumn(_Option option, {required bool tv}) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        option.label,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: _text(tv ? 28 : 17, weight: FontWeight.w700, height: 1.15),
      ),
      if ((option.hint ?? '').isNotEmpty) ...[
        SizedBox(height: tv ? 6 : 2),
        Text(
          option.hint!,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: _text(tv ? 19 : 14, color: _muted),
        ),
      ],
    ],
  );

  /// Which option opens focused: the current answer, else the first.
  int _focusIndex(List<_Option> options, ShuffleStep step) {
    final index = options.indexWhere((o) => o.value == _answers[step]);
    return index < 0 ? 0 : index;
  }

  Widget _tvOptions(AppLocalizations l10n, ShuffleStep step) {
    final status = _status(l10n, tv: true);
    if (status != null) return status;
    final options = _options(l10n, step);
    final focus = _focusIndex(options, step);
    final simple = step != ShuffleStep.library && step != ShuffleStep.genre;
    if (simple) {
      return Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          height: 250,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var n = 0; n < options.length; n++) ...[
                if (n > 0) const SizedBox(width: 20),
                Expanded(
                  child: _optionTile(
                    options[n],
                    step,
                    tv: true,
                    first: n == focus,
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }
    final library = step == ShuffleStep.library;
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        mainAxisExtent: library ? 250 : 130,
      ),
      itemCount: options.length,
      itemBuilder: (_, n) =>
          _optionTile(options[n], step, tv: true, first: n == focus),
    );
  }

  Widget _tvRail(AppLocalizations l10n, List<ShuffleStep> steps, int current) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.shufflePickYourAnswers,
          style: _text(
            15,
            weight: FontWeight.w700,
            color: _muted,
            spacing: 1.4,
          ),
        ),
        const SizedBox(height: 16),
        for (var n = 0; n < steps.length; n++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _railRow(l10n, steps[n], n, current),
          ),
      ],
    );
  }

  Widget _railRow(
    AppLocalizations l10n,
    ShuffleStep step,
    int index,
    int current,
  ) {
    final isCurrent = index == current;
    final answer = _answers[step];
    final done = !isCurrent && answer != null;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
      decoration: BoxDecoration(
        color: isCurrent
            ? AppColorScheme.accent.withValues(alpha: 0.14)
            : AppColorScheme.onSurface.withValues(alpha: 0.04),
        borderRadius: AppRadius.circular(16),
        border: Border.all(
          color: isCurrent ? AppColorScheme.accent : Colors.transparent,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done
                  ? AppColorScheme.accent
                  : AppColorScheme.onSurface.withValues(alpha: 0.12),
            ),
            child: done
                ? Icon(
                    Icons.check_rounded,
                    size: 20,
                    color: AppColorScheme.onAccent,
                  )
                : Text(
                    '${index + 1}',
                    style: _text(16, weight: FontWeight.w700),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _question(l10n, step).$1,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _text(
                    16,
                    color: isCurrent ? AppColorScheme.onSurface : _muted,
                    weight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                if (answer != null)
                  Text(
                    _answerLabel(l10n, step, answer),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _text(18, weight: FontWeight.w700),
                  ),
              ],
            ),
          ),
          if (done)
            FocusableWrapper(
              onSelect: () => _go(step),
              borderRadius: 10,
              highlightOnHover: true,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Text(
                  l10n.shufflePickChange,
                  style: _text(
                    16,
                    weight: FontWeight.w600,
                    color: AppColorScheme.accent,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _tvQuestion(AppLocalizations l10n) {
    final steps = _steps(_answers);
    final step = _step;
    final current = step == null ? steps.length : steps.indexOf(step);
    final (title, sub) = step == null ? ('', '') : _question(l10n, step);
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _pill(tv: true),
              const Spacer(),
              if (step != null)
                Text(
                  l10n.shufflePickProgress(current + 1, steps.length),
                  style: _text(20, weight: FontWeight.w600, color: _muted),
                ),
            ],
          ),
          const SizedBox(height: 18),
          _bars(steps, current, tv: true),
          const SizedBox(height: 32),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 360, child: _tvRail(l10n, steps, current)),
                const SizedBox(width: 44),
                Expanded(
                  child: step == null
                      ? (_status(l10n, tv: true) ?? _nothing(l10n, tv: true))
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.shufflePickQuestionCaption(current + 1),
                              style: _text(
                                16,
                                weight: FontWeight.w700,
                                color: AppColorScheme.accent,
                                spacing: 1.8,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              title,
                              style: _text(
                                46,
                                weight: FontWeight.w800,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(sub, style: _text(22, color: _muted)),
                            const SizedBox(height: 26),
                            Expanded(
                              child: KeyedSubtree(
                                key: ValueKey(step),
                                child: _tvOptions(l10n, step),
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _button(
                _atFirstQuestion ? l10n.close : l10n.back,
                Icons.arrow_back_rounded,
                _back,
                tv: true,
              ),
              const Spacer(),
              if (step != null)
                _button(
                  l10n.playlistSortRandom,
                  Icons.casino_rounded,
                  _surprise,
                  tv: true,
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// Shown in place of a pick when nothing matched even after relaxing.
  Widget _nothing(AppLocalizations l10n, {required bool tv}) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.shufflePickNothing,
          style: _text(tv ? 30 : 20, weight: FontWeight.w700),
        ),
        SizedBox(height: tv ? 24 : 16),
        _button(
          l10n.shufflePickStartOver,
          Icons.restart_alt_rounded,
          _startOver,
          tv: tv,
          focusNode: _playNode,
        ),
      ],
    ),
  );

  List<Widget> _meta(
    AppLocalizations l10n,
    AggregatedItem item, {
    required bool tv,
  }) {
    final size = tv ? 20.0 : 14.0;
    final rating = item.officialRating;
    final runtime = item.type == 'Movie' ? item.runtime : null;
    final year = item.productionYear;
    final score = item.communityRating;
    final status = item.isPlayed
        ? l10n.watched
        : _inProgress(item)
        ? l10n.shufflePickInProgress
        : null;
    return [
      if (rating != null && rating.isNotEmpty)
        Container(
          padding: EdgeInsets.symmetric(horizontal: tv ? 7 : 5),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColorScheme.onSurface.withValues(alpha: 0.5),
            ),
            borderRadius: AppRadius.circular(4),
          ),
          child: Text(rating, style: _text(size - 2, weight: FontWeight.w600)),
        ),
      if (tv && item.genres.isNotEmpty)
        Text(item.genres.take(3).join(', '), style: _text(size)),
      if (runtime != null && runtime.inMinutes > 0)
        Text(
          runtime.inHours > 0
              ? '${runtime.inHours}h ${runtime.inMinutes.remainder(60)}m'
              : '${runtime.inMinutes}m',
          style: _text(size),
        ),
      if (year != null) Text('$year', style: _text(size)),
      if (score != null && score > 0)
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.star_rounded, size: size + 2, color: _kAmber),
            const SizedBox(width: 4),
            Text(score.toStringAsFixed(1), style: _text(size)),
          ],
        ),
      if (status != null)
        Container(
          padding: EdgeInsets.symmetric(horizontal: tv ? 12 : 8, vertical: 2),
          decoration: BoxDecoration(
            color: AppColorScheme.accent.withValues(alpha: 0.18),
            borderRadius: AppRadius.circular(999),
          ),
          child: Text(
            status,
            style: _text(
              size - 2,
              weight: FontWeight.w600,
              color: AppColorScheme.accent,
            ),
          ),
        ),
    ];
  }

  bool _inProgress(AggregatedItem item) => item.type == 'Series'
      ? shuffleSeriesStarted(item) ||
            (_picks?.startedSeries.contains(item.id) ?? false)
      : (item.playedPercentage ?? 0) > 0;

  String? _countText(AppLocalizations l10n, ShufflePicks picks) {
    final total = picks.total;
    if (total == null || total < picks.matches.length) return null;
    return l10n.shufflePickCount(_pos + 1, total);
  }

  /// Where the next few matches after the current pick sit in the list.
  List<int> _alsoFits(ShufflePicks picks) => [
    for (var n = 1; n < picks.matches.length && n <= 4; n++)
      (_pos + n) % picks.matches.length,
  ];

  Widget _poster(AggregatedItem item, int index, double width) =>
      FocusableWrapper(
        onSelect: () => setState(() => _pos = index),
        borderRadius: 10,
        highlightOnHover: true,
        semanticLabel: item.name,
        child: ClipRRect(
          borderRadius: AppRadius.circular(10),
          child: SizedBox(
            width: width,
            height: width * 1.5,
            child: _image(
              _posterUrl(item, (width * 3).round()),
              placeholder: Container(
                color: AppColorScheme.onSurface.withValues(alpha: 0.08),
                alignment: Alignment.center,
                padding: const EdgeInsets.all(6),
                child: Text(
                  item.name,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  style: _text(12),
                ),
              ),
            ),
          ),
        ),
      );

  Widget _tvPick(AppLocalizations l10n, AggregatedItem item) {
    final picks = _picks!;
    final steps = _steps(_answers).where(_answers.containsKey).toList();
    final countText = _countText(l10n, picks);
    final also = _alsoFits(picks);
    final background = _background;
    return Stack(
      fit: StackFit.expand,
      children: [
        _image(_backdropUrl(item, 1920) ?? _posterUrl(item, 900)),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                background.withValues(alpha: 0.96),
                background.withValues(alpha: 0.7),
                background.withValues(alpha: 0),
              ],
              stops: const [0, 0.45, 0.8],
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                background.withValues(alpha: 0.95),
                background.withValues(alpha: 0),
              ],
              stops: const [0, 0.55],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (final step in steps)
                    _chip(l10n, step, tv: true, editing: true),
                  _pillButton(
                    l10n.shufflePickStartOver,
                    _startOver,
                    tv: true,
                    accent: true,
                  ),
                ],
              ),
              const Spacer(),
              Text(
                picks.relaxed.isEmpty
                    ? l10n.shufflePickPicked
                    : l10n.shufflePickClosest,
                style: _text(
                  18,
                  weight: FontWeight.w700,
                  color: AppColorScheme.accent,
                  spacing: 1.8,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 960,
                child: Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: _text(60, weight: FontWeight.w800, height: 1.05),
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: _meta(l10n, item, tv: true),
              ),
              if (picks.relaxed.isNotEmpty) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: 900,
                  child: Text(
                    _relaxedNote(l10n, picks.relaxed),
                    style: _text(19, color: _kAmber),
                  ),
                ),
              ],
              const SizedBox(height: 14),
              SizedBox(
                width: 860,
                child: Text(
                  item.overview ?? '',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: _text(
                    21,
                    height: 1.4,
                    color: AppColorScheme.onSurface.withValues(alpha: 0.86),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _button(
                    l10n.play,
                    Icons.play_arrow_rounded,
                    () => _play(item),
                    tv: true,
                    primary: true,
                    focusNode: _playNode,
                  ),
                  const SizedBox(width: 16),
                  _button(
                    l10n.shufflePickMoreInfo,
                    Icons.info_outline_rounded,
                    () => _moreInfo(item),
                    tv: true,
                  ),
                  const SizedBox(width: 16),
                  _button(
                    picks.matches.length > 1
                        ? l10n.shufflePickNotThisOne
                        : l10n.shufflePickShuffleAgain,
                    Icons.shuffle_rounded,
                    _reroll,
                    tv: true,
                  ),
                  const Spacer(),
                  if (also.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.shufflePickAlsoFits,
                          style: _text(
                            15,
                            weight: FontWeight.w700,
                            color: _muted,
                            spacing: 1.4,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            for (final index in also) ...[
                              if (index != also.first)
                                const SizedBox(width: 14),
                              _poster(picks.matches[index], index, 100),
                            ],
                          ],
                        ),
                      ],
                    ),
                ],
              ),
              if (countText != null) ...[
                const SizedBox(height: 14),
                Text(countText, style: _text(18, color: _muted)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _phoneQuestion(AppLocalizations l10n) {
    final steps = _steps(_answers);
    final step = _step;
    final current = step == null ? steps.length : steps.indexOf(step);
    final chips = [
      for (final s in steps)
        if (_answers.containsKey(s) && s != step) s,
    ];
    final question = step == null ? null : _question(l10n, step);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _pill(tv: false),
              const Spacer(),
              if (step != null)
                Text(
                  l10n.shufflePickProgressShort(current + 1, steps.length),
                  style: _text(14, weight: FontWeight.w600, color: _muted),
                ),
            ],
          ),
          const SizedBox(height: 14),
          _bars(steps, current, tv: false),
          if (chips.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in chips)
                  _chip(l10n, s, tv: false, editing: _editing),
              ],
            ),
          ],
          const SizedBox(height: 18),
          if (question != null) ...[
            Text(
              l10n.shufflePickQuestionCaption(current + 1),
              style: _text(
                12,
                weight: FontWeight.w700,
                color: AppColorScheme.accent,
                spacing: 1.4,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              question.$1,
              style: _text(26, weight: FontWeight.w800, height: 1.1),
            ),
            const SizedBox(height: 6),
            Text(question.$2, style: _text(15, color: _muted, height: 1.35)),
            const SizedBox(height: 14),
          ],
          Expanded(
            child: step == null
                ? (_status(l10n, tv: false) ?? _nothing(l10n, tv: false))
                : KeyedSubtree(
                    key: ValueKey(step),
                    child: _phoneOptions(l10n, step),
                  ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _button(
                _atFirstQuestion ? l10n.close : l10n.back,
                Icons.arrow_back_rounded,
                _back,
                tv: false,
              ),
              if (step != null) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: _button(
                    l10n.playlistSortRandom,
                    Icons.casino_rounded,
                    _surprise,
                    tv: false,
                    expand: true,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _phoneOptions(AppLocalizations l10n, ShuffleStep step) {
    final status = _status(l10n, tv: false);
    if (status != null) return status;
    final options = _options(l10n, step);
    final focus = _focusIndex(options, step);
    if (step == ShuffleStep.genre) {
      return GridView.builder(
        padding: const EdgeInsets.symmetric(vertical: 6),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          mainAxisExtent: 88,
        ),
        itemCount: options.length,
        itemBuilder: (_, n) =>
            _optionTile(options[n], step, tv: false, first: n == focus),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 6),
      itemCount: options.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, n) => ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 72),
        child: _optionTile(options[n], step, tv: false, first: n == focus),
      ),
    );
  }

  Widget _phonePick(AppLocalizations l10n, AggregatedItem item) {
    final picks = _picks!;
    final steps = _steps(_answers).where(_answers.containsKey).toList();
    final countText = _countText(l10n, picks);
    final also = _alsoFits(picks);
    final background = _background;
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 380,
          child: _image(_backdropUrl(item, 1080) ?? _posterUrl(item, 900)),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 150,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  background.withValues(alpha: 0.85),
                  background.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 180,
          left: 0,
          right: 0,
          height: 202,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [background, background.withValues(alpha: 0)],
                stops: const [0.06, 1],
              ),
            ),
          ),
        ),
        SafeArea(
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 22),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight - 38),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          for (final step in steps)
                            _chip(l10n, step, tv: false, editing: true),
                          _pillButton(
                            l10n.shufflePickStartOver,
                            _startOver,
                            tv: false,
                            accent: true,
                          ),
                        ],
                      ),
                      const Spacer(),
                      const SizedBox(height: 120),
                      Text(
                        picks.relaxed.isEmpty
                            ? l10n.shufflePickPicked
                            : l10n.shufflePickClosest,
                        style: _text(
                          12,
                          weight: FontWeight.w700,
                          color: AppColorScheme.accent,
                          spacing: 1.4,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.name,
                        style: _text(28, weight: FontWeight.w800, height: 1.1),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: _meta(l10n, item, tv: false),
                      ),
                      if (item.genres.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          item.genres.join(', '),
                          style: _text(14, color: _muted),
                        ),
                      ],
                      if (picks.relaxed.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          _relaxedNote(l10n, picks.relaxed),
                          style: _text(13, color: _kAmber, height: 1.35),
                        ),
                      ],
                      const SizedBox(height: 10),
                      Text(
                        item.overview ?? '',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: _text(
                          15,
                          height: 1.4,
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.86,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _button(
                        l10n.play,
                        Icons.play_arrow_rounded,
                        () => _play(item),
                        tv: false,
                        primary: true,
                        expand: true,
                        focusNode: _playNode,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: _button(
                              l10n.shufflePickMoreInfo,
                              Icons.info_outline_rounded,
                              () => _moreInfo(item),
                              tv: false,
                              expand: true,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _button(
                              picks.matches.length > 1
                                  ? l10n.shufflePickNotThisOne
                                  : l10n.shufflePickShuffleAgain,
                              Icons.shuffle_rounded,
                              _reroll,
                              tv: false,
                              expand: true,
                            ),
                          ),
                        ],
                      ),
                      if (countText != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          countText,
                          textAlign: TextAlign.center,
                          style: _text(13, color: _muted),
                        ),
                      ],
                      if (also.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Text(
                          l10n.shufflePickAlsoFits,
                          style: _text(
                            11,
                            weight: FontWeight.w700,
                            color: _muted,
                            spacing: 1.1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            for (final index in also) ...[
                              if (index != also.first)
                                const SizedBox(width: 10),
                              _poster(picks.matches[index], index, 74),
                            ],
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
