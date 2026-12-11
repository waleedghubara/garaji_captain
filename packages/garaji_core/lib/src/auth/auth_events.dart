import 'dart:async';

class AuthEvents {
  AuthEvents();

  final StreamController<AuthEvent> _controller =
      StreamController<AuthEvent>.broadcast();

  Stream<AuthEvent> get stream => _controller.stream;

  bool _expiredEmitted = false;

  void sessionExpired() {
    if (_expiredEmitted) return;
    _expiredEmitted = true;
    _controller.add(AuthEvent.sessionExpired);
  }

  void reset() => _expiredEmitted = false;

  void dispose() => _controller.close();
}

enum AuthEvent { sessionExpired }
