import 'dart:async';

import 'package:flutter/foundation.dart';

import 'auth_state.dart';

String? garajiRedirect({
  required AuthState state,
  required String location,
  required String splashPath,
  required String loginPath,
  required String homePath,
  required bool Function(String location) isPublic,
  bool Function(String location)? isGuestAllowed,
}) {
  if (!state.isKnown) {
    return location == splashPath ? null : splashPath;
  }

  final publicHere = isPublic(location);
  final guestOk = publicHere || (isGuestAllowed?.call(location) ?? false);

  if (state.isAuthenticated) {
    if (location == loginPath || location == splashPath) return homePath;
    return null;
  }

  if (state.isGuest && guestOk) return null;
  if (publicHere) return null;

  final encoded = Uri.encodeComponent(location);
  return '$loginPath?redirect=$encoded';
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
