import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../config/app_environment.dart';

class NotificationChannels {
  const NotificationChannels._();

  static const String rideOffers = 'ride_offers';
  static const String rideUpdates = 'ride_updates';
  static const String tripUpdates = 'trip_updates';
  static const String general = 'general';
  static const String presence = 'presence';

  static List<AndroidNotificationChannel> captain() => const [
        AndroidNotificationChannel(
          rideOffers,
          'طلبات الرحلات',
          description: 'عروض الرحلات الواردة — صوت متكرّر وأولوية قصوى',
          importance: Importance.max,
          sound: RawResourceAndroidNotificationSound('ride_offer'),
          playSound: true,
          enableVibration: true,
        ),
        AndroidNotificationChannel(
          tripUpdates,
          'تحديثات الرحلة',
          description: 'انطلاق رحلة المقاعد، الإلغاء، وطلبات البريد',
          importance: Importance.high,
          sound: RawResourceAndroidNotificationSound('trip_update'),
          playSound: true,
        ),
        AndroidNotificationChannel(
          general,
          'عام',
          description: 'المحفظة، الرسائل، حالة الحساب، وإشعارات الإدارة',
          importance: Importance.defaultImportance,
          sound: RawResourceAndroidNotificationSound('general'),
          playSound: true,
        ),
        AndroidNotificationChannel(
          presence,
          'حالة الاتصال',
          description: 'إشعار الخدمة الأمامية أثناء الاتصال',
          importance: Importance.low,
          showBadge: false,
        ),
      ];

  static List<AndroidNotificationChannel> rider() => const [
        AndroidNotificationChannel(
          rideUpdates,
          'حالة الرحلة',
          description: 'قبول الرحلة، وصول الكابتن، البدء والإنهاء',
          importance: Importance.high,
          sound: RawResourceAndroidNotificationSound('ride_update'),
          playSound: true,
        ),
        AndroidNotificationChannel(
          tripUpdates,
          'تحديثات الحجز',
          description: 'رحلات المقاعد، الإلغاء، والبريد',
          importance: Importance.high,
          sound: RawResourceAndroidNotificationSound('trip_update'),
          playSound: true,
        ),
        AndroidNotificationChannel(
          general,
          'عام',
          description: 'المحفظة، الرسائل، حالة الحساب، وإشعارات الإدارة',
          importance: Importance.defaultImportance,
        ),
      ];

  static List<AndroidNotificationChannel> forApp(AppKind app) =>
      app == AppKind.captain ? captain() : rider();

  static String channelForType(String type, AppKind app) {
    final channel = switch (type) {
      'ride_offer' || 'mail_request_new' => rideOffers,
      'ride_accepted' ||
      'captain_heading' ||
      'captain_arrived' ||
      'ride_onboard' ||
      'ride_started' ||
      'ride_completed' ||
      'ride_expired' =>
        rideUpdates,
      'offer_closed' ||
      'ride_cancelled' ||
      'seat_trip_update' ||
      'seat_trip_departed' ||
      'mail_request_update' =>
        tripUpdates,
      _ => general,
    };

    if (app == AppKind.captain && channel == rideUpdates) {
      return tripUpdates;
    }

    return channel;
  }
}

const Set<String> silentPushTypes = {'offer_closed', 'wallet_update'};

String? iosSoundForChannel(String channelId) => switch (channelId) {
      NotificationChannels.rideOffers => 'ride_offer.caf',
      NotificationChannels.rideUpdates => 'ride_update.caf',
      NotificationChannels.tripUpdates => 'trip_update.caf',
      NotificationChannels.general => 'general.caf',
      _ => null,
    };
