import '../models/auth/user.dart';
import '../models/enums/enums.dart';

sealed class AuthState {
  const AuthState();

  const factory AuthState.unknown() = AuthUnknown;

  const factory AuthState.guest() = AuthGuest;

  const factory AuthState.signedOut({String? reason}) = AuthSignedOut;

  const factory AuthState.authenticated(AuthSession session) = AuthAuthenticated;

  bool get isAuthenticated => this is AuthAuthenticated;
  bool get isGuest => this is AuthGuest;
  bool get isKnown => this is! AuthUnknown;

  AuthSession? get session =>
      this is AuthAuthenticated ? (this as AuthAuthenticated).value : null;

  UserType? get userType => session?.userType;
  bool get isRider => userType == UserType.rider;
  bool get isCaptain => userType == UserType.captain;
}

class AuthUnknown extends AuthState {
  const AuthUnknown();
}

class AuthGuest extends AuthState {
  const AuthGuest();
}

class AuthSignedOut extends AuthState {
  const AuthSignedOut({this.reason});

  final String? reason;
}

class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.value);

  final AuthSession value;
}
