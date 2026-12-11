import '../api/endpoints/auth_api.dart';
import '../models/auth/user.dart';
import '../models/enums/enums.dart';
import 'auth_events.dart';
import 'device_id_service.dart';
import 'token_storage.dart';

class AuthRepository {
  AuthRepository({
    required this._api,
    required this._storage,
    required this._device,
    required this._events,
  });

  final AuthApi _api;
  final TokenStorage _storage;
  final DeviceIdService _device;
  final AuthEvents _events;

  Future<AuthSession?> restore() async {
    final token = await _storage.warmUp();
    if (token == null || token.isEmpty) return null;
    final type = await _storage.readUserType();
    final user = await _storage.readUser();
    if (type == null) return null;
    return AuthSession(
      token: token,
      userType: UserType.values.firstWhere(
        (t) => t.value == type,
        orElse: () => UserType.unknown,
      ),
      user: user ?? const {},
    );
  }

  Future<OtpChallenge> sendOtp({
    required String phone,
    required UserType userType,
  }) =>
      _api.sendOtp(phone: phone, userType: userType.value);

  Future<AuthSession> verifyOtp({
    required String phone,
    required String otpCode,
    required UserType userType,
  }) async {
    final session = await _api.verifyOtp(
      phone: phone,
      otpCode: otpCode,
      userType: userType.value,
      device: await _device.build(),
    );
    await _persist(session);
    return session;
  }

  Future<AuthSession> captainLogin({
    required String phone,
    required String password,
  }) async {
    final session = await _api.captainLogin(
      phone: phone,
      password: password,
      device: await _device.build(),
    );
    await _persist(session);
    return session;
  }

  Future<AuthSession> registerCaptain({
    required Map<String, Object?> fields,
    required Map<String, String?> documents,
  }) async {
    final device = await _device.build();
    final session = await _api.registerCaptain(
      fields: {...fields, ...device.toJson()},
      documents: documents,
    );
    await _persist(session);
    return session;
  }

  Future<void> registerDevice({required String fcmToken}) async {
    await _storage.saveFcmToken(fcmToken);
    await _api.registerDevice(await _device.build(fcmToken: fcmToken));
  }

  Future<Map<String, dynamic>> me() async {
    final user = await _api.me();
    await _storage.saveUser(user);
    return user;
  }

  Future<Map<String, dynamic>> updateMe({
    String? name,
    String? email,
    int? defaultVehicleId,
    String? profileImagePath,
  }) async {
    final user = await _api.updateMe(
      name: name,
      email: email,
      defaultVehicleId: defaultVehicleId,
      profileImagePath: profileImagePath,
    );
    await _storage.saveUser(user);
    return user;
  }

  Future<void> logout() async {
    try {
      await _api.logout();
    } catch (_) {
    }
    await _storage.clearSession();
    _events.reset();
  }

  Future<void> clearLocalSession() async {
    await _storage.clearSession();
  }

  Future<void> deleteAccount() async {
    await _api.deleteMe();
    await _storage.clearSession();
    _events.reset();
  }

  Future<void> _persist(AuthSession session) async {
    await _storage.saveSession(
      token: session.token,
      userType: session.userType.value,
      user: session.user,
    );
    _events.reset();
  }
}
