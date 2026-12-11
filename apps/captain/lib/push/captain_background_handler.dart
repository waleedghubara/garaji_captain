import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:garaji_core/garaji_core.dart';

import '../firebase_options.dart';
import 'pending_offer_store.dart';
import 'push_decision.dart';

FirebaseOptions _firebaseOptions() => DefaultFirebaseOptions.currentPlatform;

@pragma('vm:entry-point')
Future<void> captainBackgroundHandler(RemoteMessage message) async {
  try {
    await Firebase.initializeApp(options: _firebaseOptions());

    final store = await PendingOfferStore.open();
    final now = DateTime.now().toUtc();

    final action = decidePushAction(
      message.data,
      now: now,
      alreadyShown: store.shown(now: now),
    );

    final local = FlutterLocalNotificationsPlugin();

    switch (action) {
      case ShowOffer():
        await _showOffer(local, action, now, message.data);
        await store.remember(action.offerId, action.expiresAt);

      case ShowMailOffer():
        await _showMailOffer(local, action, message.data);

      case CancelOffer():
        await local.cancel(id: action.offerId);
        await store.forget(action.offerId);

      case IgnorePush():
        debugPrint('دفع مُتجاهَل: ${action.reason}');
    }
  } catch (error, stack) {
    debugPrint('فشل معالج الدفع الخلفي: $error\n$stack');
  }
}

Future<void> _showOffer(
  FlutterLocalNotificationsPlugin local,
  ShowOffer offer,
  DateTime now,
  Map<String, dynamic> data,
) async {
  final channel = NotificationChannels.rideOffers;

  await local.show(
    id: offer.offerId,
    title: offer.title,
    body: offer.body,
    notificationDetails: NotificationDetails(
      android: AndroidNotificationDetails(
        channel,
        'عروض الرحلات',
        importance: Importance.max,
        priority: Priority.max,
        category: AndroidNotificationCategory.call,
        fullScreenIntent: true,
        timeoutAfter: offer.timeoutFrom(now).inMilliseconds,
        sound: const RawResourceAndroidNotificationSound('ride_offer'),
        playSound: true,
      ),
      iOS: const DarwinNotificationDetails(
        sound: 'ride_offer.caf',
        interruptionLevel: InterruptionLevel.timeSensitive,
      ),
    ),
    payload: FcmService.encodePayload(_stringMap(data)),
  );
}

Future<void> _showMailOffer(
  FlutterLocalNotificationsPlugin local,
  ShowMailOffer offer,
  Map<String, dynamic> data,
) async {
  await local.show(
    id: offer.notificationId,
    title: offer.title,
    body: offer.body,
    notificationDetails: NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationChannels.rideOffers,
        'عروض الرحلات',
        importance: Importance.max,
        priority: Priority.max,
        category: AndroidNotificationCategory.call,
        fullScreenIntent: true,
        timeoutAfter: ShowMailOffer.timeout.inMilliseconds,
        sound: const RawResourceAndroidNotificationSound('ride_offer'),
        playSound: true,
      ),
      iOS: const DarwinNotificationDetails(
        sound: 'ride_offer.caf',
        interruptionLevel: InterruptionLevel.timeSensitive,
      ),
    ),
    payload: FcmService.encodePayload(_stringMap(data)),
  );
}

Map<String, String> _stringMap(Map<String, dynamic> data) =>
    {for (final entry in data.entries) entry.key: '${entry.value}'};
