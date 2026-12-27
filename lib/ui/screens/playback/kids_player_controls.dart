import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';

const _accent = Color(0xFFFFC933);
const _ink = Color(0xFF161936);
const _panel = Color(0xDB0E1028);
const _pill = Color(0xCC0E1028);
const _button = Color(0xFF2E3470);
const _track = Color(0xFF3A3F78);
const _switchOff = Color(0xFF5A6099);
const _muted = Color(0xFFC5C9EE);

/// Past this share of the episode the bar says it's almost done.
const _almostDoneAt = 0.7;

/// The next episode the Up next card offers.
class KidsUpNext {
  const KidsUpNext({
    required this.title,
    required this.onPlay,
    this.image,
    this.number,
  });

  final String title;
  final ImageProvider? image;
  final int? number;
  final VoidCallback onPlay;
}

/// The player controls in Kids Mode: a way home, the show, the spoken
/// language, a thick bar with no clock, three big buttons, a switch for words
/// on screen and the next episode. Laid out on a 1280 by 720 screen and scaled
/// to fit this one.
class KidsPlayerControls extends StatefulWidget {
  const KidsPlayerControls({
    super.key,
    required this.showName,
    required this.tick,
    required this.progress,
    required this.isPlaying,
    required this.playFocusNode,
    required this.homeFocusNode,
    required this.onHome,
    required this.onPlayPause,
    required this.onBack,
    required this.onForward,
    this.logo,
    this.episodeName,
    this.wordsOn = false,
    this.onToggleWords,
    this.upNext,
    this.panelKey,
    this.languageName,
    this.onNextLanguage,
  });

  final String showName;
  final String? episodeName;
  final ImageProvider? logo;

  /// Rebuilds the bar, which reads [progress] each time.
  final ValueListenable<int> tick;
  final double Function() progress;

  final bool isPlaying;
  final FocusNode playFocusNode;

  /// Up from the bottom row lands here, and down from here lands on Play.
  final FocusNode homeFocusNode;
  final VoidCallback onHome;
  final VoidCallback onPlayPause;
  final VoidCallback onBack;
  final VoidCallback onForward;

  /// Without it there are no words to show, so the switch is left out.
  final VoidCallback? onToggleWords;
  final bool wordsOn;
  final KidsUpNext? upNext;

  /// Sits on the bottom panel and the space under it, so the player can
  /// measure how far up its own prompts have to sit.
  final Key? panelKey;

  /// The language being spoken. Each press moves to the next one, and without
  /// [onNextLanguage] there's only one, so the button is left out.
  final String? languageName;
  final VoidCallback? onNextLanguage;

  @override
  State<KidsPlayerControls> createState() => _KidsPlayerControlsState();
}

class _KidsPlayerControlsState extends State<KidsPlayerControls> {
  final _words = FocusNode();
  final _back = FocusNode();
  final _forward = FocusNode();
  final _next = FocusNode();
  final _language = FocusNode();

  @override
  void dispose() {
    for (final node in [_words, _back, _forward, _next, _language]) {
      node.dispose();
    }
    super.dispose();
  }

  /// Left and right walk the bottom row and stop at its ends.
  VoidCallback? _step(FocusNode from, int by) {
    final row = [
      if (widget.onToggleWords != null) _words,
      _back,
      widget.playFocusNode,
      _forward,
      if (widget.upNext != null) _next,
    ];
    final i = row.indexOf(from) + by;
    return i < 0 || i >= row.length ? null : row[i].requestFocus;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.sizeOf(context);
    final insets = MediaQuery.paddingOf(context);
    final u = math.min(size.width / 1280, size.height / 720).clamp(0.5, 2.0);
    final label = TextStyle(
      color: Colors.white,
      fontSize: 22 * u,
      fontWeight: FontWeight.w700,
    );
    final hasLanguage =
        widget.onNextLanguage != null && widget.languageName != null;

    return Stack(
      children: [
        Positioned(
          left: insets.left + 56 * u,
          right: insets.right + 56 * u,
          top: insets.top + 32 * u,
          child: Row(
            children: [
              _KidButton(
                semanticLabel: l10n.home,
                focusNode: widget.homeFocusNode,
                onDown: widget.playFocusNode.requestFocus,
                onRight: hasLanguage ? _language.requestFocus : null,
                onPressed: widget.onHome,
                radius: 32 * u,
                u: u,
                color: _pill,
                child: Container(
                  height: 64 * u,
                  padding: EdgeInsets.fromLTRB(20 * u, 0, 28 * u, 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 24 * u,
                      ),
                      SizedBox(width: 8 * u),
                      Text(l10n.home, style: label),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 20 * u),
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: _title(u, label),
                ),
              ),
              if (hasLanguage) ...[
                SizedBox(width: 20 * u),
                _languageButton(u, label, l10n),
              ],
            ],
          ),
        ),
        Positioned(
          left: insets.left + 56 * u,
          right: insets.right + 56 * u,
          bottom: 0,
          child: Container(
            key: widget.panelKey,
            margin: EdgeInsets.only(bottom: insets.bottom + 32 * u),
            padding: EdgeInsets.symmetric(horizontal: 32 * u, vertical: 24 * u),
            decoration: BoxDecoration(
              color: _panel,
              borderRadius: BorderRadius.circular(36 * u),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _progressBar(u, label, l10n),
                SizedBox(height: 20 * u),
                Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: widget.onToggleWords == null
                            ? null
                            : FittedBox(
                                fit: BoxFit.scaleDown,
                                child: _wordsSwitch(u, label, l10n),
                              ),
                      ),
                    ),
                    SizedBox(width: 24 * u),
                    _transport(u, l10n),
                    SizedBox(width: 24 * u),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: widget.upNext == null
                            ? null
                            : FittedBox(
                                fit: BoxFit.scaleDown,
                                child: _upNextCard(u, label, l10n),
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _title(double u, TextStyle label) {
    final big = label.copyWith(fontSize: 26 * u);
    final name = Text(
      widget.showName,
      style: big,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
    return Container(
      height: 64 * u,
      padding: EdgeInsets.fromLTRB(20 * u, 0, 24 * u, 0),
      decoration: BoxDecoration(
        color: _pill,
        borderRadius: BorderRadius.circular(32 * u),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.logo != null)
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 180 * u),
              child: Image(
                image: widget.logo!,
                height: 36 * u,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => name,
              ),
            )
          else
            Flexible(child: name),
          if (widget.episodeName != null && widget.episodeName!.isNotEmpty) ...[
            SizedBox(width: 14 * u),
            Flexible(
              child: Text(
                widget.episodeName!,
                style: big,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _progressBar(double u, TextStyle label, AppLocalizations l10n) {
    return ValueListenableBuilder<int>(
      valueListenable: widget.tick,
      builder: (context, _, _) {
        final value = widget.progress().clamp(0.0, 1.0);
        return Row(
          children: [
            Expanded(
              child: Semantics(
                value: '${(value * 100).round()}%',
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final star = 44 * u;
                    return SizedBox(
                      height: star,
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.centerLeft,
                        children: [
                          Container(
                            height: 18 * u,
                            decoration: BoxDecoration(
                              color: _track,
                              borderRadius: BorderRadius.circular(9 * u),
                            ),
                          ),
                          Container(
                            width: width * value,
                            height: 18 * u,
                            decoration: BoxDecoration(
                              color: _accent,
                              borderRadius: BorderRadius.circular(9 * u),
                            ),
                          ),
                          Positioned(
                            left: (width * value - star / 2).clamp(
                              -star / 2,
                              width - star / 2,
                            ),
                            child: Icon(
                              Icons.star_rounded,
                              color: Colors.white,
                              size: star,
                              shadows: [Shadow(color: _ink, blurRadius: 3 * u)],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            if (value >= _almostDoneAt) ...[
              SizedBox(width: 24 * u),
              Text(l10n.kidsPlayerAlmostDone, style: label),
            ],
          ],
        );
      },
    );
  }

  Widget _transport(double u, AppLocalizations l10n) {
    Widget small(
      FocusNode node,
      IconData icon,
      String tooltip,
      VoidCallback onPressed,
    ) => _KidButton(
      semanticLabel: tooltip,
      focusNode: node,
      onUp: widget.homeFocusNode.requestFocus,
      onLeft: _step(node, -1),
      onRight: _step(node, 1),
      onPressed: onPressed,
      radius: 40 * u,
      u: u,
      color: _button,
      child: SizedBox(
        width: 80 * u,
        height: 80 * u,
        child: Icon(icon, color: Colors.white, size: 40 * u),
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        small(
          _back,
          Icons.fast_rewind_rounded,
          l10n.playerTooltipSeekBack,
          widget.onBack,
        ),
        SizedBox(width: 28 * u),
        _KidButton(
          semanticLabel: widget.isPlaying ? l10n.pause : l10n.play,
          focusNode: widget.playFocusNode,
          onUp: widget.homeFocusNode.requestFocus,
          onLeft: _step(widget.playFocusNode, -1),
          onRight: _step(widget.playFocusNode, 1),
          onPressed: widget.onPlayPause,
          radius: 52 * u,
          u: u,
          color: _accent,
          ringed: true,
          child: SizedBox(
            width: 104 * u,
            height: 104 * u,
            child: Icon(
              widget.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              color: _ink,
              size: 56 * u,
            ),
          ),
        ),
        SizedBox(width: 28 * u),
        small(
          _forward,
          Icons.fast_forward_rounded,
          l10n.playerTooltipSeekForward,
          widget.onForward,
        ),
      ],
    );
  }

  Widget _languageButton(double u, TextStyle label, AppLocalizations l10n) {
    return _KidButton(
      semanticLabel: '${l10n.audioLanguage}, ${widget.languageName}',
      focusNode: _language,
      onLeft: widget.homeFocusNode.requestFocus,
      onDown: widget.playFocusNode.requestFocus,
      onPressed: widget.onNextLanguage!,
      radius: 32 * u,
      u: u,
      color: _pill,
      child: Container(
        height: 64 * u,
        padding: EdgeInsets.fromLTRB(20 * u, 0, 24 * u, 0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.record_voice_over_rounded,
              color: Colors.white,
              size: 26 * u,
            ),
            SizedBox(width: 10 * u),
            Text(widget.languageName!, style: label),
          ],
        ),
      ),
    );
  }

  Widget _wordsSwitch(double u, TextStyle label, AppLocalizations l10n) {
    return _KidButton(
      semanticLabel: l10n.kidsPlayerWords,
      toggled: widget.wordsOn,
      focusNode: _words,
      onUp: widget.homeFocusNode.requestFocus,
      onRight: _step(_words, 1),
      onPressed: widget.onToggleWords!,
      radius: 32 * u,
      u: u,
      color: _button,
      child: Container(
        height: 64 * u,
        padding: EdgeInsets.fromLTRB(22 * u, 0, 14 * u, 0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.closed_caption_rounded,
              color: Colors.white,
              size: 28 * u,
            ),
            SizedBox(width: 12 * u),
            Text(l10n.kidsPlayerWords, style: label),
            SizedBox(width: 12 * u),
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 56 * u,
              height: 32 * u,
              padding: EdgeInsets.all(4 * u),
              alignment: widget.wordsOn
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              decoration: BoxDecoration(
                color: widget.wordsOn ? _accent : _switchOff,
                borderRadius: BorderRadius.circular(16 * u),
              ),
              child: Container(
                width: 24 * u,
                height: 24 * u,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _upNextCard(double u, TextStyle label, AppLocalizations l10n) {
    final next = widget.upNext!;
    return _KidButton(
      semanticLabel: '${l10n.upNext}, ${next.title}',
      focusNode: _next,
      onUp: widget.homeFocusNode.requestFocus,
      onLeft: _step(_next, -1),
      onPressed: next.onPlay,
      radius: 24 * u,
      u: u,
      color: _button,
      child: Padding(
        padding: EdgeInsets.fromLTRB(8 * u, 8 * u, 12 * u, 8 * u),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16 * u),
              child: SizedBox(
                width: 96 * u,
                height: 64 * u,
                child: next.image == null
                    ? const ColoredBox(color: _track)
                    : Image(
                        image: next.image!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            const ColoredBox(color: _track),
                      ),
              ),
            ),
            SizedBox(width: 14 * u),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 220 * u),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.upNext.toUpperCase(),
                    style: label.copyWith(
                      color: _muted,
                      fontSize: 15 * u,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9 * u,
                    ),
                  ),
                  Text(
                    next.title,
                    style: label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (next.number != null) ...[
              SizedBox(width: 14 * u),
              Container(
                width: 48 * u,
                height: 48 * u,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _accent, width: 4 * u),
                ),
                child: Text(
                  '${next.number}',
                  style: label.copyWith(fontSize: 20 * u),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A big button that takes a tap, a click or the remote's select, and turns
/// its edge white and grows a little while focused or under the mouse.
class _KidButton extends StatefulWidget {
  const _KidButton({
    required this.semanticLabel,
    required this.onPressed,
    required this.radius,
    required this.u,
    required this.color,
    required this.child,
    this.focusNode,
    this.toggled,
    this.onUp,
    this.onDown,
    this.onLeft,
    this.onRight,
    this.ringed = false,
  });

  final String semanticLabel;
  final VoidCallback onPressed;
  final double radius;
  final double u;
  final Color color;
  final Widget child;
  final FocusNode? focusNode;
  final bool? toggled;

  /// Where each arrow goes. Without one the key does nothing, so focus never
  /// wanders off to something hidden behind the controls.
  final VoidCallback? onUp;
  final VoidCallback? onDown;
  final VoidCallback? onLeft;
  final VoidCallback? onRight;

  /// The play button's round outer ring, faint until it lights up.
  final bool ringed;

  @override
  State<_KidButton> createState() => _KidButtonState();
}

class _KidButtonState extends State<_KidButton> {
  bool _focused = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final lit = _focused || _hovered;
    return Semantics(
      button: true,
      toggled: widget.toggled,
      label: widget.semanticLabel,
      excludeSemantics: true,
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: (_, event) {
          if (event is KeyDownEvent || event is KeyRepeatEvent) {
            final moves = {
              LogicalKeyboardKey.arrowUp: widget.onUp,
              LogicalKeyboardKey.arrowDown: widget.onDown,
              LogicalKeyboardKey.arrowLeft: widget.onLeft,
              LogicalKeyboardKey.arrowRight: widget.onRight,
            };
            if (moves.containsKey(event.logicalKey)) {
              moves[event.logicalKey]?.call();
              return KeyEventResult.handled;
            }
          }
          if (event is KeyDownEvent &&
              (event.logicalKey == LogicalKeyboardKey.select ||
                  event.logicalKey == LogicalKeyboardKey.enter ||
                  event.logicalKey == LogicalKeyboardKey.gameButtonA)) {
            widget.onPressed();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            onTap: widget.onPressed,
            child: AnimatedScale(
              scale: lit ? 1.08 : 1.0,
              duration: const Duration(milliseconds: 150),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: widget.ringed
                    ? EdgeInsets.all(5 * widget.u)
                    : EdgeInsets.zero,
                decoration: widget.ringed
                    ? BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: lit ? Colors.white : Colors.white30,
                          width: 5 * widget.u,
                        ),
                      )
                    : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  decoration: BoxDecoration(
                    color: widget.color,
                    borderRadius: BorderRadius.circular(widget.radius),
                    border: Border.all(
                      color: lit && !widget.ringed
                          ? Colors.white
                          : Colors.transparent,
                      width: 4 * widget.u,
                    ),
                  ),
                  child: widget.child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
