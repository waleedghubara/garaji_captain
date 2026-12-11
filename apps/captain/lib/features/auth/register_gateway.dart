import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'register_policy.dart';

abstract interface class RegisterGateway {
  Future<OtpChallenge> sendOtp(String phone);

  Future<void> register(RegisterDraft draft);
}

class _LiveRegisterGateway implements RegisterGateway {
  const _LiveRegisterGateway(this._api, this._auth);

  final AuthApi _api;
  final AuthController _auth;

  @override
  Future<OtpChallenge> sendOtp(String phone) => _api.sendOtp(
        phone: PhoneFormat.normalizeIraq(phone),
        userType: UserType.captain.value,
      );

  @override
  Future<void> register(RegisterDraft draft) => _auth.registerCaptain(
        fields: RegisterPolicy.fields(draft),
        documents: RegisterPolicy.documents(draft),
      );
}

final registerGatewayProvider = Provider<RegisterGateway>(
  (ref) => _LiveRegisterGateway(
    ref.watch(authApiProvider),
    ref.watch(authControllerProvider),
  ),
);
