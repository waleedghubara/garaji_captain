import 'dart:async';

import 'package:flutter/foundation.dart';

import '../l10n/strings/common.dart';
import '../models/auth/user.dart';
import '../models/enums/enums.dart';
import 'auth_events.dart';
import 'auth_repository.dart';
import 'auth_state.dart';
import 'guest_mode.dart';

class AuthController extends ChangeNotifier {
  AuthController({
    required this._repository,
    required this._guest,
    required this._events,
  }) {
    _subscription = _events.stream.listen((event) {
      if (event == AuthEvent.sessionExpired) {
        unawaited(_handleSessionExpired());
      }
    });
  }

  final AuthRepository _repository;
  final GuestMode _guest;
  final AuthEvents _events;
  StreamSubscription<AuthEvent>? _subscription;

  AuthState _state = const AuthState.unknown();
  AuthState get state => _state;

  AuthSession? get session => _state.session;

  Future<AuthState> restore() async {
    final session = await _repository.restore();
    if (session != null) {
      return _set(AuthState.authenticated(session));
    }
    return _set(_guest.isGuest ? const AuthState.guest()
                               : const AuthState.signedOut());
  }

  Future<void> continueAsGuest() async {
    await _guest.enter();
    _set(const AuthState.guest());
  }

  Future<AuthSession> verifyOtp({
    required String phone,
    required String otpCode,
    required UserType userType,
  }) async {
    final session = await _repository.verifyOtp(
      phone: phone,
      otpCode: otpCode,
      userType: userType,
    );
    await _guest.exit();
    _set(AuthState.authenticated(session));
    return session;
  }

  Future<AuthSession> captainLogin({
    required String phone,
    required String password,
  }) async {
    final session =
        await _repository.captainLogin(phone: phone, password: password);
    await _guest.exit();
    _set(AuthState.authenticated(session));
    return session;
  }

  Future<AuthSession> registerCaptain({
    required Map<String, Object?> fields,
    required Map<String, String?> documents,
  }) async {
    final session = await _repository.registerCaptain(
      fields: fields,
      documents: documents,
    );
    await _guest.exit();
    _set(AuthState.authenticated(session));
    return session;
  }

  void updateUser(Map<String, dynamic> user) {
    final current = _state.session;
    if (current == null) return;
    _set(AuthState.authenticated(current.copyWith(user: user)));
  }

  Future<Map<String, dynamic>> updateProfile({
    String? name,
    String? email,
    int? defaultVehicleId,
    String? profileImagePath,
  }) async {
    final user = await _repository.updateMe(
      name: name,
      email: email,
      defaultVehicleId: defaultVehicleId,
      profileImagePath: profileImagePath,
    );

    final current = _state.session;
    if (current != null) {
      final resolvedName = (user['name'] as String?)?.trim() ?? '';
      _set(
        AuthState.authenticated(
          current.copyWith(
            user: user,
            profileComplete: current.profileComplete || resolvedName.isNotEmpty,
          ),
        ),
      );
    }

    return user;
  }

  Future<void> refreshMe() async {
    if (!_state.isAuthenticated) return;
    updateUser(await _repository.me());
  }

  Future<void> logout() async {
    await _repository.logout();
    await _guest.exit();
    _set(const AuthState.signedOut());
  }

  Future<void> deleteAccount() async {
    await _repository.deleteAccount();
    await _guest.exit();
    _set(const AuthState.signedOut(reason: GarajiStrings.accountDeleted));
  }

  Future<void> _handleSessionExpired() async {
    if (!_state.isAuthenticated) return;
    await _repository.clearLocalSession();
    _set(const AuthState.signedOut(reason: GarajiStrings.sessionExpired));
  }

  AuthState _set(AuthState next) {
    _state = next;
    notifyListeners();
    return next;
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
