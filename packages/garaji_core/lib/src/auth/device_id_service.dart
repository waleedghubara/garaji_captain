import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:uuid/uuid.dart';

import '../models/auth/user.dart';
import '../models/enums/enums.dart';
import 'token_storage.dart';

class DeviceIdService {
  DeviceIdService(this._storage);

  final TokenStorage _storage;
  static const Uuid _uuid = Uuid();

  String? _deviceId;
  String? _appVersion;

  Future<String> deviceId() async {
    if (_deviceId != null) return _deviceId!;
    final stored = await _storage.readDeviceId();
    if (stored != null && stored.isNotEmpty) return _deviceId = stored;
    final generated = _uuid.v4();
    await _storage.saveDeviceId(generated);
    return _deviceId = generated;
  }

  Future<String> appVersion() async {
    if (_appVersion != null) return _appVersion!;
    final info = await PackageInfo.fromPlatform();
    return _appVersion = info.version;
  }

  DevicePlatform get platform {
    if (kIsWeb) return DevicePlatform.web;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => DevicePlatform.android,
      TargetPlatform.iOS => DevicePlatform.ios,
      _ => DevicePlatform.web,
    };
  }

  Future<DeviceInfo> build({String? fcmToken}) async => DeviceInfo(
        deviceId: await deviceId(),
        platform: platform,
        fcmToken: fcmToken ?? await _storage.readFcmToken(),
        appVersion: await appVersion(),
      );

  Future<String?> manufacturer() async {
    if (kIsWeb) return null;
    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final info = await DeviceInfoPlugin().androidInfo;
        return info.manufacturer;
      }
    } catch (_) {
    }
    return null;
  }
}
