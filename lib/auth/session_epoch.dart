/// Counts account changes: every restore, switch and sign-out bumps it.
///
/// Work that awaits the server, storage or a platform channel and then writes
/// state shared across accounts (settings, caches, notifiers, the active
/// session) captures a token first and checks it before each write. A token
/// from before a switch is stale, and its result belongs to the account that
/// was left, so it's dropped.
///
/// Only [SessionRepository] bumps it, when an account change starts.
class SessionEpoch {
  SessionEpoch();

  /// The app's one counter. Services take a [SessionEpoch] in their
  /// constructor for tests and fall back to this one.
  static final SessionEpoch shared = SessionEpoch();

  int _value = 0;

  int get value => _value;

  void bump() => _value++;

  SessionToken capture() => SessionToken._(this, _value);
}

/// The account change a piece of work started under.
class SessionToken {
  const SessionToken._(this._epoch, this._value);

  final SessionEpoch _epoch;
  final int _value;

  /// False once the account has changed since [SessionEpoch.capture].
  bool get isCurrent => _epoch._value == _value;

  bool get isStale => !isCurrent;
}
