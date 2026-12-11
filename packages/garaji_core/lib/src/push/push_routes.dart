import '../config/app_environment.dart';
import 'push_event.dart';

abstract class PushRoutes {
  const PushRoutes();

  String? resolve(PushEvent event);

  static PushRoutes forApp(AppKind app) =>
      app == AppKind.captain ? const CaptainPushRoutes() : const RiderPushRoutes();
}

class CaptainPushRoutes extends PushRoutes {
  const CaptainPushRoutes();

  @override
  String? resolve(PushEvent event) => switch (event) {
        RideOfferEvent(:final offerId) when offerId != null => '/offer/$offerId',

        OfferClosedEvent() => null,

        RideUpdateEvent(:final tripId) when tripId != null => '/trip/$tripId',
        SeatTripEvent(:final tripId) when tripId != null => '/trip/$tripId',
        ChatMessageEvent(:final rideId) when rideId != null =>
          '/chat/$rideId',
        MailEvent(:final mailRequestId) when mailRequestId != null =>
          '/mail/$mailRequestId',
        WalletUpdateEvent() => '/wallet',
        AccountStatusEvent() => '/account-status',
        AdminBroadcastEvent() => '/notifications',
        SupportReplyEvent(:final ticketId) when ticketId != null => '/support/tickets/$ticketId',
        AppUpdateEvent() => null,
        _ => null,
      };
}

class RiderPushRoutes extends PushRoutes {
  const RiderPushRoutes();

  @override
  String? resolve(PushEvent event) => switch (event) {
        RideUpdateEvent(:final rideId) when rideId != null => '/ride/$rideId',
        SeatTripEvent(:final rideId) when rideId != null => '/ride/$rideId',
        ChatMessageEvent(:final rideId) when rideId != null => '/ride/$rideId/chat',
        MailEvent(:final mailRequestId) when mailRequestId != null =>
          '/mail/$mailRequestId',
        WalletUpdateEvent() => '/wallet',
        AccountStatusEvent() => '/account',
        AdminBroadcastEvent() => '/notifications',
        SupportReplyEvent(:final ticketId) when ticketId != null => '/support/$ticketId',

        RideOfferEvent() || OfferClosedEvent() => null,
        AppUpdateEvent() => null,
        _ => null,
      };
}
