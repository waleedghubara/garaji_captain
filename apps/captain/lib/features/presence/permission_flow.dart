import 'package:flutter/foundation.dart';
import 'package:garaji_core/garaji_core.dart';

enum PermissionStep {
  rationale,

  whileInUse,

  always,

  openSettings,

  enableLocationServices,

  notifications,

  fullScreenIntent,

  ready,

  blocked,
}

class PermissionFlow {
  const PermissionFlow._();

  static const int androidTiramisu = 33;

  static const int androidUpsideDown = 34;

  static PermissionStep next({
    required LocationPermissionState location,
    required bool rationaleShown,
    required TargetPlatform platform,
    int androidSdk = 0,
    bool notificationsGranted = true,
    bool fullScreenIntentAllowed = true,
  }) {
    if (!rationaleShown) return PermissionStep.rationale;

    switch (location) {
      case LocationPermissionState.serviceDisabled:
        return PermissionStep.enableLocationServices;

      case LocationPermissionState.blockedGuest:
        return PermissionStep.blocked;

      case LocationPermissionState.deniedForever:
        return PermissionStep.openSettings;

      case LocationPermissionState.denied:
        return PermissionStep.whileInUse;

      case LocationPermissionState.grantedWhileInUse:
        if (platform == TargetPlatform.android) return PermissionStep.always;
        return _afterLocation(
          platform: platform,
          androidSdk: androidSdk,
          notificationsGranted: notificationsGranted,
          fullScreenIntentAllowed: fullScreenIntentAllowed,
        );

      case LocationPermissionState.granted:
        return _afterLocation(
          platform: platform,
          androidSdk: androidSdk,
          notificationsGranted: notificationsGranted,
          fullScreenIntentAllowed: fullScreenIntentAllowed,
        );
    }
  }

  static PermissionStep _afterLocation({
    required TargetPlatform platform,
    required int androidSdk,
    required bool notificationsGranted,
    required bool fullScreenIntentAllowed,
  }) {
    if (!notificationsGranted &&
        (platform != TargetPlatform.android || androidSdk >= androidTiramisu)) {
      return PermissionStep.notifications;
    }

    if (platform == TargetPlatform.android &&
        androidSdk >= androidUpsideDown &&
        !fullScreenIntentAllowed) {
      return PermissionStep.fullScreenIntent;
    }

    return PermissionStep.ready;
  }

  static bool canGoOnline(PermissionStep step) => step == PermissionStep.ready;

  static bool isRecoverable(PermissionStep step) =>
      step != PermissionStep.blocked && step != PermissionStep.ready;
}
