import 'package:garaji_core/garaji_core.dart';

sealed class DeepLinkAction {
  const DeepLinkAction();
}

class Navigate extends DeepLinkAction {
  const Navigate(this.path, {this.refresh = const {}});

  final String path;
  final Set<DeepLinkRefresh> refresh;
}

class RefreshOnly extends DeepLinkAction {
  const RefreshOnly(this.targets);

  final Set<DeepLinkRefresh> targets;
}

class NoAction extends DeepLinkAction {
  const NoAction(this.reason);

  final String reason;
}

enum DeepLinkRefresh { wallet, profile }

class DeepLinkMapper {
  const DeepLinkMapper._();

  static DeepLinkAction route(
    Map<String, dynamic> data, {
    bool Function(int tripId)? isActiveTrip,
  }) {
    final event = PushEvent.fromData(data);
    switch (event) {
      case RideOfferEvent(:final offerId):
        return offerId == null
            ? const NoAction('عرضٌ بلا offer_id')
            : Navigate('/offer/$offerId');

      case OfferClosedEvent():
        return const NoAction('إغلاقُ عرض — الصندوق يتولّاه');

      case RideUpdateEvent(:final tripId):
        if (event.type == 'ride_expired') {
          return const NoAction('انتهاءُ عرض — الصندوق يتولّاه');
        }
        if (tripId == null) return const Navigate('/trips');
        if (event.type == 'ride_cancelled') {
          final active = isActiveTrip?.call(tripId) ?? false;
          return Navigate(active ? '/trip/$tripId' : '/trips/$tripId');
        }
        return Navigate('/trip/$tripId');

      case SeatTripEvent(:final tripId):
        return tripId == null ? const Navigate('/home') : Navigate('/trip/$tripId');

      case ChatMessageEvent(:final rideId):
        final tripId = int.tryParse(event.raw['trip_id'] ?? '');
        if (tripId != null && rideId != null) {
          return Navigate('/trip/$tripId/rides/$rideId/chat');
        }
        return tripId != null ? Navigate('/trip/$tripId') : const Navigate('/trips');

      case WalletUpdateEvent():
        return const RefreshOnly({DeepLinkRefresh.wallet});

      case AccountStatusEvent():
        return const Navigate('/account-status', refresh: {DeepLinkRefresh.profile});

      case MailEvent(:final mailRequestId):
        if (mailRequestId == null) return const Navigate('/mail');
        if (event.type == 'mail_request_new') return Navigate('/mail-offer/$mailRequestId');
        return Navigate('/mail/$mailRequestId');

      case AdminBroadcastEvent():
        return const Navigate('/notifications');

      case SupportReplyEvent(:final ticketId):
        return ticketId == null ? const Navigate('/support/tickets') : Navigate('/support/tickets/$ticketId');

      case AppUpdateEvent():
        return const NoAction('تحديثٌ — بوابة الإقلاع تتولّاه');

      case UnknownPushEvent():
        return const Navigate('/notifications');
    }
  }
}
