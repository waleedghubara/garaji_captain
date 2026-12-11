import 'package:dio/dio.dart';

import '../../models/auth/user.dart';
import '../../models/registration/registration_field.dart';
import '../api_client.dart';
import '../multipart.dart';
import '_parsers.dart';

class AuthApi {
  const AuthApi(this._client);

  final ApiClient _client;

  Future<OtpChallenge> sendOtp({
    required String phone,
    required String userType,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/auth/otp/send',
      body: {'phone': phone, 'user_type': userType},
      parse: asMap,
    );
    return OtpChallenge.fromJson(res.data);
  }

  Future<AuthSession> verifyOtp({
    required String phone,
    required String otpCode,
    required String userType,
    required DeviceInfo device,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/auth/otp/verify',
      body: {
        'phone': phone,
        'otp_code': otpCode,
        'user_type': userType,
        'device': device.toJson(),
      },
      parse: asMap,
    );
    return AuthSession.fromJson(res.data);
  }

  Future<AuthSession> captainLogin({
    required String phone,
    required String password,
    required DeviceInfo device,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/auth/captain/login',
      body: {
        'phone': phone,
        'password': password,
        'device': device.toJson(),
      },
      parse: asMap,
    );
    return AuthSession.fromJson(res.data);
  }

  Future<AuthSession> registerCaptain({
    required Map<String, Object?> fields,
    required Map<String, String?> documents,
  }) async {
    final builder = MultipartBuilder()..fields(fields);
    documents.forEach(builder.file);
    final res = await _client.upload<Map<String, dynamic>>(
      '/auth/captain/register',
      form: builder.build(),
      parse: asMap,
    );
    return AuthSession.fromJson(res.data);
  }

  Future<List<RegistrationField>> registrationFields(String scope) async {
    final res = await _client.get<List<RegistrationField>>(
      '/registration/fields',
      query: {'scope': scope},
      parse: (data) => asList(data, RegistrationField.fromJson),
    );
    return res.data;
  }

  Future<void> registerDevice(DeviceInfo device) => _client.post<void>(
        '/auth/device',
        body: device.toJson(),
        parse: asVoid,
      );

  Future<void> logout() => _client.post<void>('/auth/logout', parse: asVoid);

  Future<Map<String, dynamic>> me() async {
    final res = await _client.get<Map<String, dynamic>>('/me', parse: asMap);
    return res.data;
  }

  Future<Map<String, dynamic>> updateMe({
    String? name,
    String? email,
    int? defaultVehicleId,
    String? profileImagePath,
  }) async {
    if (profileImagePath != null && profileImagePath.isNotEmpty) {
      final form = (MultipartBuilder()
            ..field('name', name)
            ..field('email', email)
            ..field('default_vehicle_id', defaultVehicleId)
            ..file('profile_image', profileImagePath))
          .build();
      final res = await _client.upload<Map<String, dynamic>>(
        '/me',
        form: form,
        method: 'PATCH',
        parse: asMap,
      );
      return res.data;
    }
    final res = await _client.patch<Map<String, dynamic>>(
      '/me',
      body: <String, Object?>{
        'name': ?name,
        'email': ?email,
        'default_vehicle_id': ?defaultVehicleId,
      },
      parse: asMap,
    );
    return res.data;
  }

  Future<void> deleteMe() => _client.delete<void>('/me', parse: asVoid);
}

class OtpChallenge {
  const OtpChallenge({required this.expiresIn, required this.resendAfter});

  factory OtpChallenge.fromJson(Map<String, dynamic> json) => OtpChallenge(
        expiresIn: (json['expires_in'] as num?)?.toInt() ?? 600,
        resendAfter: (json['resend_after'] as num?)?.toInt() ?? 60,
      );

  final int expiresIn;

  final int resendAfter;
}

typedef AuthCancelToken = CancelToken;
