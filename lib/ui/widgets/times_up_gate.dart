import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../auth/models/user.dart';
import '../../auth/repositories/user_repository.dart';
import '../../data/services/access_schedule_service.dart';
import '../../l10n/app_localizations.dart';
import '../../util/calendar_days.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/user_image_url.dart';
import '../navigation/app_router.dart';
import '../navigation/destinations.dart';
import 'user_avatar_image.dart';

/// Covers the whole app while the signed in user's access schedule doesn't
/// allow the current time, and nothing at all otherwise.
///
/// The session stays signed in underneath. The server turns the user away for
/// the length of the closed window anyway, and this goes away by itself when it
/// opens again, so a child who comes back doesn't have to sign in again. The
/// way out for anyone else on the device is Switch User, which opens the user
/// picker without signing anyone out, so a saved profile stays on it. The
/// screen steps aside while the picker is showing and comes back if the same
/// user is picked again.
class TimesUpGate extends StatelessWidget {
  const TimesUpGate({
    super.key,
    this.service,
    this.onSwitchUser,
    this.now = DateTime.now,
    this.currentPath,
    this.routeChanges,
    this.user,
  });

  /// The service to watch, for a test. Defaults to the app's own.
  final AccessScheduleService? service;

  /// What Switch User does, for a test. Defaults to opening the user picker.
  final Future<void> Function()? onSwitchUser;

  /// The clock "today" and "tomorrow" are read against, for a test.
  final DateTime Function() now;

  /// The page the app is on and what tells this it changed, for a test.
  /// Default to the app's router.
  final String Function()? currentPath;
  final Listenable? routeChanges;

  /// Whose time is up, for a test. Defaults to the signed in user.
  final User? user;

  /// Whether the screen is up, which is also when the back button has to leave
  /// the app alone. Not while the user picker is showing, where the schedule is
  /// closed but nobody is in the app to turn away.
  static bool isShowing({
    AccessScheduleService? service,
    String Function()? currentPath,
  }) {
    final watched = service ?? GetIt.instance<AccessScheduleService>();
    final path = (currentPath ?? _routerPath)();
    return watched.isBlocked && !Destinations.isSignedOutRoute(path);
  }

  static String _routerPath() =>
      appRouter.routerDelegate.currentConfiguration.uri.path;

  @override
  Widget build(BuildContext context) {
    final watched = service ?? GetIt.instance<AccessScheduleService>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        watched,
        routeChanges ?? appRouter.routerDelegate,
      ]),
      builder: (context, _) {
        if (!isShowing(service: watched, currentPath: currentPath)) {
          return const SizedBox.shrink();
        }
        final account = user ?? _signedInUser();
        return _TimesUp(
          nextAccess: watched.status.nextAccess,
          name: account?.name,
          avatarUrl: _avatarUrl(account),
          now: now,
          onSwitchUser: onSwitchUser ?? _openUserPicker,
        );
      },
    );
  }

  static User? _signedInUser() => GetIt.instance.isRegistered<UserRepository>()
      ? GetIt.instance<UserRepository>().currentUser
      : null;

  static String? _avatarUrl(User? user) {
    if (user == null || !GetIt.instance.isRegistered<MediaServerClient>()) {
      return null;
    }
    return taggedUserImageUrl(GetIt.instance<MediaServerClient>(), user);
  }

  static Future<void> _openUserPicker() async {
    final user = GetIt.instance<UserRepository>().currentUser;
    appRouter.go(
      user == null
          ? Destinations.serverSelect
          : '${Destinations.server}?serverId=${Uri.encodeComponent(user.serverId)}',
    );
  }
}

/// Keeps the app under [TimesUpGate] from holding or taking the focus while the
/// screen is up.
///
/// Playback stops and the app goes home the moment the schedule closes, and the
/// home screen asks for focus when it appears, after the screen has taken it.
/// Asking once can't win that, so everything underneath is taken out of the
/// focus tree for as long as the screen shows. Without it the remote's select
/// key goes to the screen under the overlay and the button does nothing.
class TimesUpFocusGuard extends StatelessWidget {
  const TimesUpFocusGuard({
    super.key,
    required this.child,
    this.service,
    this.currentPath,
    this.routeChanges,
  });

  final Widget child;

  /// The same stand-ins [TimesUpGate] takes, for a test.
  final AccessScheduleService? service;
  final String Function()? currentPath;
  final Listenable? routeChanges;

  @override
  Widget build(BuildContext context) {
    final watched = service ?? GetIt.instance<AccessScheduleService>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        watched,
        routeChanges ?? appRouter.routerDelegate,
      ]),
      builder: (context, child) => ExcludeFocus(
        excluding: TimesUpGate.isShowing(
          service: watched,
          currentPath: currentPath,
        ),
        child: child!,
      ),
      child: child,
    );
  }
}

class _TimesUp extends StatefulWidget {
  const _TimesUp({
    required this.nextAccess,
    required this.name,
    required this.avatarUrl,
    required this.now,
    required this.onSwitchUser,
  });

  final DateTime? nextAccess;
  final String? name;
  final String? avatarUrl;
  final DateTime Function() now;
  final Future<void> Function() onSwitchUser;

  @override
  State<_TimesUp> createState() => _TimesUpState();
}

class _TimesUpState extends State<_TimesUp> {
  static const _avatarSize = 96.0;

  final _button = FocusNode(debugLabel: 'Time\'s up Switch User');
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _scheduleTick();
    // With the app underneath out of the focus tree (TimesUpFocusGuard) nothing
    // else can hold the focus, so the remote's select key reaches this button.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _button.requestFocus();
    });
  }

  /// The countdown goes down a minute at a time, and "tomorrow" turns into
  /// "today" at midnight with nothing else changing, so the screen is drawn
  /// again as each minute starts. It can stay up all night.
  void _scheduleTick() {
    final moment = widget.now();
    // Counted from the seconds rather than by building the next minute's
    // time, which in the hour repeated when clocks go back lands in the past.
    final untilNextMinute =
        const Duration(minutes: 1) -
        Duration(
          seconds: moment.second,
          milliseconds: moment.millisecond,
          microseconds: moment.microsecond,
        );
    _tick = Timer(untilNextMinute, () {
      if (!mounted) return;
      setState(() {});
      _scheduleTick();
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    _button.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final now = widget.now();
    final resumes = timesUpResumeMessage(
      l10n: l10n,
      nextAccess: widget.nextAccess,
      now: now,
      use24Hour: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    final backIn = timesUpBackInMessage(
      l10n: l10n,
      nextAccess: widget.nextAccess,
      now: now,
    );
    final name = widget.name;
    final text = Theme.of(context).textTheme;

    // The only thing to focus here is the button, so the arrow keys have
    // nowhere to go. Left to the app, Up takes the focus off it and select then
    // does nothing, so they are used up here.
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (node, event) => event.logicalKey.isDirectional
          ? KeyEventResult.handled
          : KeyEventResult.ignored,
      // The app underneath shows through dimmed, and blurred where the device
      // can afford it, so the artwork it was showing stays as a backdrop.
      child: BackdropFilter(
        enabled: GlassSettings.blursBackdrop,
        filter: ImageFilter.blur(
          sigmaX: GlassSettings.capSigma(30),
          sigmaY: GlassSettings.capSigma(30),
        ),
        child: Material(
          color: AppColorScheme.background.withValues(
            alpha: GlassSettings.blursBackdrop ? 0.75 : 0.86,
          ),
          child: Center(
            // Scrolls when the screen is too short for it all, such as a phone
            // on its side, so Switch User can still be reached.
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipOval(
                        child: UserAvatarImage(
                          url: widget.avatarUrl,
                          size: _avatarSize,
                          fallback: _avatarFallback(name, text),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        l10n.timesUpTitle,
                        textAlign: TextAlign.center,
                        style: text.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        name == null || name.isEmpty
                            ? l10n.timesUpMessage
                            : l10n.timesUpMessageNamed(name),
                        textAlign: TextAlign.center,
                        style: text.bodyLarge?.copyWith(
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                      if (backIn != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          backIn,
                          textAlign: TextAlign.center,
                          style: text.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColorScheme.accent,
                          ),
                        ),
                      ],
                      if (resumes != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          resumes,
                          textAlign: TextAlign.center,
                          style: text.bodyMedium?.copyWith(
                            color: AppColorScheme.onSurface.withValues(
                              alpha: 0.6,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 32),
                      FilledButton(
                        focusNode: _button,
                        onPressed: widget.onSwitchUser,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColorScheme.accent,
                          minimumSize: const Size(200, 52),
                        ),
                        child: Text(l10n.switchUser),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _avatarFallback(String? name, TextTheme text) => Container(
    width: _avatarSize,
    height: _avatarSize,
    alignment: Alignment.center,
    color: AppColorScheme.accent,
    child: name == null || name.isEmpty
        ? const Icon(Icons.schedule_rounded, size: 56, color: Colors.white)
        : Text(
            name.characters.first.toUpperCase(),
            style: text.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
  );
}

/// How many minutes until the user may come back, as a sentence, or null when
/// that's an hour or more away or there's no opening to name. Counted up to
/// the whole minute, so the last minute reads 1 rather than 0.
@visibleForTesting
String? timesUpBackInMessage({
  required AppLocalizations l10n,
  required DateTime? nextAccess,
  required DateTime now,
}) {
  if (nextAccess == null) return null;
  final seconds = nextAccess.difference(now).inSeconds;
  if (seconds <= 0) return null;
  final minutes = (seconds + 59) ~/ 60;
  if (minutes >= 60) return null;
  return l10n.timesUpBackIn(minutes);
}

/// When the user may come back, as a sentence, or null when the schedule has no
/// later opening to name. A time later today reads "today at", one tomorrow
/// "tomorrow at", one within the week names the weekday, and anything further
/// names the date.
@visibleForTesting
String? timesUpResumeMessage({
  required AppLocalizations l10n,
  required DateTime? nextAccess,
  required DateTime now,
  required bool use24Hour,
}) {
  if (nextAccess == null) return null;
  final locale = l10n.localeName;
  final time = (use24Hour ? DateFormat.Hm(locale) : DateFormat.jm(locale))
      .format(nextAccess);

  final daysAway = calendarDaysBetween(now, nextAccess);
  if (daysAway <= 0) return l10n.timesUpResumesToday(time);
  if (daysAway == 1) return l10n.timesUpResumesTomorrow(time);
  // A weekday name alone is only clear within the coming week. A week out it
  // is the weekday of today, so it names the date as well.
  final when = daysAway < 7
      ? DateFormat.EEEE(locale).format(nextAccess)
      : DateFormat.MMMMEEEEd(locale).format(nextAccess);
  return l10n.timesUpResumesOn(when, time);
}
