library;

sealed class PushEvent {
  const PushEvent({required this.type, required this.raw});

  final String type;

  final Map<String, String> raw;

  String? get title => raw['title'];
  String? get body => raw['body'];

  factory PushEvent.fromData(Map<String, dynamic> data) {
    final raw = <String, String>{
      for (final entry in data.entries)
        entry.key: entry.value?.toString() ?? '',
    };
    final type = raw['type'] ?? '';

    return switch (type) {
      'ride_offer' => RideOfferEvent(raw: raw),
      'offer_closed' => OfferClosedEvent(raw: raw),
      'ride_accepted' ||
      'captain_heading' ||
      'captain_arrived' ||
      'ride_onboard' ||
      'ride_started' ||
      'ride_completed' ||
      'ride_cancelled' ||
      'ride_expired' =>
        RideUpdateEvent(type: type, raw: raw),
      'seat_trip_update' || 'seat_trip_departed' =>
        SeatTripEvent(type: type, raw: raw),
      'chat_message' => ChatMessageEvent(raw: raw),
      'wallet_update' => WalletUpdateEvent(raw: raw),
      'account_status' => AccountStatusEvent(raw: raw),
      'mail_request_new' || 'mail_request_update' =>
        MailEvent(type: type, raw: raw),
      'admin_broadcast' => AdminBroadcastEvent(raw: raw),
      'app_update' => AppUpdateEvent(raw: raw),
      'support_reply' => SupportReplyEvent(raw: raw),
      _ => UnknownPushEvent(type: type, raw: raw),
    };
  }

  static int? _int(Map<String, String> raw, String key) {
    final value = raw[key];
    if (value == null || value.isEmpty) return null;
    return int.tryParse(value);
  }

  static bool _bool(Map<String, String> raw, String key) {
    final value = raw[key]?.toLowerCase();
    return value == '1' || value == 'true';
  }

  static double? _double(Map<String, String> raw, String key) {
    final value = raw[key];
    if (value == null || value.isEmpty) return null;
    return double.tryParse(value);
  }

  static DateTime? _time(Map<String, String> raw, String key) {
    final value = raw[key];
    if (value == null || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }
}

final class RideOfferEvent extends PushEvent {
  const RideOfferEvent({required super.raw}) : super(type: 'ride_offer');

  int? get offerId => PushEvent._int(raw, 'offer_id');
  int? get rideId => PushEvent._int(raw, 'ride_id');
  int? get wave => PushEvent._int(raw, 'wave');

  DateTime? get expiresAt => PushEvent._time(raw, 'expires_at');

  int? get price => PushEvent._int(raw, 'price');
  int? get commissionAmount => PushEvent._int(raw, 'commission_amount');
  int? get captainEarnings => PushEvent._int(raw, 'captain_earnings');
  String? get mode => raw['mode'];
  int? get seats => PushEvent._int(raw, 'seats');

  bool get frontSeat {
    final value = raw['front_seat']?.trim().toLowerCase();
    return value == '1' || value == 'true';
  }

  String? get tierName {
    final value = raw['tier_name']?.trim();
    return value == null || value.isEmpty ? null : value;
  }
  double? get pickupLat => PushEvent._double(raw, 'pickup_lat');
  double? get pickupLng => PushEvent._double(raw, 'pickup_lng');
  String? get pickupAddress => raw['pickup_address'];
  String? get fromGovernorate => raw['from_governorate'];
  String? get toGovernorate => raw['to_governorate'];
  int? get distanceM => PushEvent._int(raw, 'distance_m');
}

final class OfferClosedEvent extends PushEvent {
  const OfferClosedEvent({required super.raw}) : super(type: 'offer_closed');

  int? get offerId => PushEvent._int(raw, 'offer_id');
  int? get rideId => PushEvent._int(raw, 'ride_id');
  String? get reason => raw['reason'];
}

final class RideUpdateEvent extends PushEvent {
  const RideUpdateEvent({required super.type, required super.raw});

  int? get rideId => PushEvent._int(raw, 'ride_id');
  int? get tripId => PushEvent._int(raw, 'trip_id');
  String? get status => raw['status'];
  int? get captainId => PushEvent._int(raw, 'captain_id');
  String? get captainName => raw['captain_name'];
  int? get etaS => PushEvent._int(raw, 'eta_s');
  int? get priceTotal => PushEvent._int(raw, 'price_total');
  bool get rateable => PushEvent._bool(raw, 'rateable');
  String? get cancelledBy => raw['cancelled_by'];
}

final class SeatTripEvent extends PushEvent {
  const SeatTripEvent({required super.type, required super.raw});

  int? get tripId => PushEvent._int(raw, 'trip_id');
  int? get rideId => PushEvent._int(raw, 'ride_id');
  int? get seatsTaken => PushEvent._int(raw, 'seats_taken');
  int? get seatsTotal => PushEvent._int(raw, 'seats_total');
}

final class ChatMessageEvent extends PushEvent {
  const ChatMessageEvent({required super.raw}) : super(type: 'chat_message');

  int? get rideId => PushEvent._int(raw, 'ride_id');
  int? get messageId => PushEvent._int(raw, 'message_id');
  String? get senderType => raw['sender_type'];
  String? get preview => raw['preview'];
}

final class WalletUpdateEvent extends PushEvent {
  const WalletUpdateEvent({required super.raw}) : super(type: 'wallet_update');

  double? get balance => PushEvent._double(raw, 'balance');
  String? get reason => raw['reason'];
}

final class AccountStatusEvent extends PushEvent {
  const AccountStatusEvent({required super.raw})
      : super(type: 'account_status');

  String? get status => raw['status'];
  bool get isSuspended => PushEvent._bool(raw, 'is_suspended');
  String? get reason => raw['reason'];
  int? get vehicleId => PushEvent._int(raw, 'vehicle_id');
}

final class MailEvent extends PushEvent {
  const MailEvent({required super.type, required super.raw});

  int? get mailRequestId => PushEvent._int(raw, 'mail_request_id');
  String? get status => raw['status'];
  String? get fromGovernorate => raw['from_governorate'];
  String? get toGovernorate => raw['to_governorate'];
  int? get price => PushEvent._int(raw, 'price');
}

final class AdminBroadcastEvent extends PushEvent {
  const AdminBroadcastEvent({required super.raw})
      : super(type: 'admin_broadcast');

  int? get notificationId => PushEvent._int(raw, 'notification_id');
}

final class AppUpdateEvent extends PushEvent {
  const AppUpdateEvent({required super.raw}) : super(type: 'app_update');

  String? get versionName => raw['version_name'];
  bool get isForceUpdate => PushEvent._bool(raw, 'is_force_update');
}

final class SupportReplyEvent extends PushEvent {
  const SupportReplyEvent({required super.raw}) : super(type: 'support_reply');

  int? get ticketId => PushEvent._int(raw, 'ticket_id');

  String? get status => raw['status'];
}

final class UnknownPushEvent extends PushEvent {
  const UnknownPushEvent({required super.type, required super.raw});
}
