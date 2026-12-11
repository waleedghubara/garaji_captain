import '../models/enums/enums.dart';

class ChatPolicy {
  const ChatPolicy._();

  static const Set<RideStatus> openStatuses = {
    RideStatus.accepted,
    RideStatus.waitingDeparture,
    RideStatus.headingTo,
    RideStatus.arrived,
    RideStatus.onboard,
    RideStatus.inProgress,
  };

  static bool isOpen(RideStatus status) => openStatuses.contains(status);

  static const String closedMessageAr = 'انتهت الرحلة';
}
