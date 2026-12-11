import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

import 'permission_flow.dart';

class PresencePermissions {
  const PresencePermissions({
    required this.location,
    required this.notificationsGranted,
    this.fullScreenIntentAllowed = true,
    this.androidSdk = 0,
  });

  final LocationPermissionState location;
  final bool notificationsGranted;
  final bool fullScreenIntentAllowed;
  final int androidSdk;

  bool get isReady =>
      PermissionFlow.next(
        location: location,
        rationaleShown: true,
        platform: defaultTargetPlatform,
        androidSdk: androidSdk,
        notificationsGranted: notificationsGranted,
        fullScreenIntentAllowed: fullScreenIntentAllowed,
      ) ==
      PermissionStep.ready;
}

class PresencePermissionGate {
  PresencePermissionGate({
    LocationService? location,
    Future<bool> Function()? requestNotifications,
    Future<bool> Function()? notificationsGranted,
  })  : _location = location ?? LocationService(),
        _requestNotifications = requestNotifications ?? _askNotifications,
        _notificationsGranted = notificationsGranted ?? _hasNotifications;

  final LocationService _location;
  final Future<bool> Function() _requestNotifications;
  final Future<bool> Function() _notificationsGranted;

  static Future<bool> _askNotifications() async =>
      (await ph.Permission.notification.request()).isGranted;

  static Future<bool> _hasNotifications() async =>
      ph.Permission.notification.isGranted;

  Future<PresencePermissions> read(AuthState auth) async => PresencePermissions(
        location: await _location.current(auth),
        notificationsGranted: await _notificationsGranted(),
        androidSdk: _androidSdk,
      );

  Future<PermissionStep> ensure({
    required AuthState auth,
    required Future<bool> Function() showRationale,
  }) async {
    if (!await showRationale()) return PermissionStep.rationale;

    var state = await _location.current(auth);
    var notifications = await _notificationsGranted();

    for (var attempt = 0; attempt < 6; attempt++) {
      final step = PermissionFlow.next(
        location: state,
        rationaleShown: true,
        platform: defaultTargetPlatform,
        androidSdk: _androidSdk,
        notificationsGranted: notifications,
      );

      switch (step) {
        case PermissionStep.ready:
        case PermissionStep.blocked:
        case PermissionStep.openSettings:
        case PermissionStep.enableLocationServices:
        case PermissionStep.fullScreenIntent:
          return step;

        case PermissionStep.whileInUse:
          state = await _location.requestWhenInUse(auth);

        case PermissionStep.always:
          state = await _location.requestAlways(auth);
          if (state == LocationPermissionState.grantedWhileInUse) {
            return PermissionStep.openSettings;
          }

        case PermissionStep.notifications:
          notifications = await _requestNotifications();
          if (!notifications) return PermissionStep.notifications;

        case PermissionStep.rationale:
          return step;
      }
    }

    return PermissionStep.blocked;
  }

  Future<bool> openSettings() => _location.openSettings();

  Future<bool> openLocationSettings() => _location.openLocationSettings();

  int get _androidSdk =>
      defaultTargetPlatform == TargetPlatform.android
          ? PermissionFlow.androidUpsideDown
          : 0;
}

abstract final class LocationDisclosure {
  static const String title = 'استخدام بيانات موقعك';

  static const String statement =
      'يجمع تطبيق «كابتن گراجي» بيانات موقعك الدقيق لتمكين استقبال الطلبات '
      'القريبة منك، ومشاركة موقعك مع الراكب أثناء الرحلة، وحفظ مسار الرحلة — '
      'حتى عندما يكون التطبيق مغلقاً أو غير مستخدم، ما دمت في وضع «متصل».';

  static const String nearby =
      'الطلبات القريبة: يُرسَل موقعك إلى خوادم گراجي باستمرار وأنت متصل، '
      'لنوجّه إليك طلبات الرحلات والمقاعد والبريد القريبة منك.';

  static const String rider =
      'الراكب: يرى موقعك ومسارك أثناء رحلته فقط، ليعرف متى تصل.';

  static const String trip =
      'سجلّ الرحلة والدعم: يُحفظ مسار كل رحلة مع سجلّها، ويرى فريق تشغيل '
      'گراجي موقعك وأنت متصل لمتابعة الرحلات ومعالجة الشكاوى.';

  static const String noSale =
      'لا نبيع موقعك، ولا نستخدمه للإعلانات، ولا نشاركه مع أي جهة أخرى.';

  static const String control =
      'حين تختار «غير متصل» يتوقّف جمع الموقع كلياً. ويظهر إشعارٌ دائم ما دام '
      'يعمل، ويمكنك سحب الإذن من إعدادات الهاتف في أي وقت.';

  static const String nextStep =
      'بعد موافقتك يطلب النظام الإذن: اختر «أثناء استخدام التطبيق»، ثم '
      '«السماح طوال الوقت» في الإعدادات ليستمرّ استقبال الطلبات والشاشة مقفلة.';

  static const String accept = 'أوافق';
  static const String decline = 'لا أوافق';
}

Future<bool> showLocationRationale(BuildContext context) async {
  final agreed = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    builder: (context) => BottomSheetScaffold(
      title: LocationDisclosure.title,
      actions: [
        SecondaryButton(
          label: LocationDisclosure.decline,
          onPressed: () async => Navigator.of(context).pop(false),
        ),
        PrimaryButton(
          label: LocationDisclosure.accept,
          onPressed: () async => Navigator.of(context).pop(true),
        ),
      ],
      child: const _LocationDisclosureBody(),
    ),
  );

  return agreed ?? false;
}

class _LocationDisclosureBody extends StatelessWidget {
  const _LocationDisclosureBody();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.location_on_outlined, size: 24, color: context.palette.accent),
              const SizedBox(width: GarajiSpacing.md),
              Expanded(
                child: Text(
                  LocationDisclosure.statement,
                  style: text.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: GarajiSpacing.lg),
          const _Reason(icon: Icons.near_me_outlined, text: LocationDisclosure.nearby),
          const SizedBox(height: GarajiSpacing.md),
          const _Reason(icon: Icons.person_pin_circle_outlined, text: LocationDisclosure.rider),
          const SizedBox(height: GarajiSpacing.md),
          const _Reason(icon: Icons.route_outlined, text: LocationDisclosure.trip),
          const SizedBox(height: GarajiSpacing.md),
          const _Reason(icon: Icons.block_outlined, text: LocationDisclosure.noSale),
          const SizedBox(height: GarajiSpacing.md),
          const _Reason(icon: Icons.power_settings_new_outlined, text: LocationDisclosure.control),
          const SizedBox(height: GarajiSpacing.lg),
          Text(
            LocationDisclosure.nextStep,
            style: text.bodySmall?.copyWith(color: context.appMuted),
          ),
        ],
      ),
    );
  }
}

class _Reason extends StatelessWidget {
  const _Reason({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: context.palette.accent),
          const SizedBox(width: GarajiSpacing.md),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      );
}
