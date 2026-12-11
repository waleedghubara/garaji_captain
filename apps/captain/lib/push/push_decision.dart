import 'package:garaji_core/garaji_core.dart';

sealed class PushAction {
  const PushAction();
}

class ShowOffer extends PushAction {
  const ShowOffer({
    required this.offerId,
    required this.expiresAt,
    required this.title,
    required this.body,
  });

  final int offerId;
  final DateTime expiresAt;
  final String title;
  final String body;

  Duration timeoutFrom(DateTime now) {
    final left = expiresAt.difference(now);
    return left.isNegative ? Duration.zero : left;
  }
}

class ShowMailOffer extends PushAction {
  const ShowMailOffer({
    required this.mailRequestId,
    required this.title,
    required this.body,
  });

  final int mailRequestId;
  final String title;
  final String body;

  int get notificationId => -mailRequestId;

  static const Duration timeout = Duration(minutes: 15);
}

class CancelOffer extends PushAction {
  const CancelOffer(this.offerId);
  final int offerId;
}

class IgnorePush extends PushAction {
  const IgnorePush(this.reason);
  final String reason;
}

PushAction decidePushAction(
  Map<String, dynamic> data, {
  required DateTime now,
  required Set<int> alreadyShown,
}) {
  final event = PushEvent.fromData(data);

  switch (event) {
    case RideOfferEvent():
      final offerId = event.offerId;
      if (offerId == null) return const IgnorePush('حمولة بلا offer_id');

      final expiresAt = event.expiresAt;
      if (expiresAt == null) return const IgnorePush('حمولة بلا expires_at');

      if (!expiresAt.isAfter(now)) return const IgnorePush('العرض منتهٍ');

      if (alreadyShown.contains(offerId)) {
        return const IgnorePush('عرض أُظهر من قبل');
      }

      return ShowOffer(
        offerId: offerId,
        expiresAt: expiresAt,
        title: 'طلب رحلة جديد',
        body: _offerBody(event),
      );

    case MailEvent(:final mailRequestId) when event.type == 'mail_request_new':
      if (mailRequestId == null) return const IgnorePush('بريد بلا mail_request_id');
      return ShowMailOffer(
        mailRequestId: mailRequestId,
        title: event.title ?? 'طلب بريد جديد',
        body: event.body ?? _mailBody(event),
      );

    case OfferClosedEvent():
      final offerId = event.offerId;
      return offerId == null
          ? const IgnorePush('إغلاق بلا offer_id')
          : CancelOffer(offerId);

    case RideUpdateEvent() when event.type == 'ride_expired':
      final rideId = event.rideId;
      return rideId == null
          ? const IgnorePush('انتهاء بلا ride_id')
          : CancelOffer(rideId);

    default:
      return IgnorePush('نوع لا يخصّ العروض: ${event.type}');
  }
}

String _mailBody(MailEvent event) {
  final route = [event.fromGovernorate, event.toGovernorate].whereType<String>().join(' ← ');
  final price = event.price;
  if (route.isEmpty) return price == null ? 'اضغط للتفاصيل' : Money.iqd(price);
  return price == null ? route : '$route • ${Money.iqd(price)}';
}

String _offerBody(RideOfferEvent event) {
  final earnings = event.captainEarnings;
  final body = earnings == null
      ? 'اضغط للتفاصيل'
      : 'صافي أرباحك ${Money.iqd(earnings)}';
  final tier = event.tierName;
  final withTier = tier == null ? body : '$body · فئة $tier';
  return event.frontSeat ? '$withTier · المقعد الأمامي' : withTier;
}
