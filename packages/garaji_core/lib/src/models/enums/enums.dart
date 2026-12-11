import 'package:json_annotation/json_annotation.dart';

@JsonEnum(valueField: 'value')
enum UserType {
  rider('rider'),
  captain('captain'),
  admin('admin'),
  unknown('unknown');

  const UserType(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum DevicePlatform {
  android('android'),
  ios('ios'),
  web('web'),
  unknown('unknown');

  const DevicePlatform(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum RideMode {
  fullCar('full_car'),
  seat('seat'),
  unknown('unknown');

  const RideMode(this.value);
  final String value;

  bool get isSeat => this == RideMode.seat;
}

@JsonEnum(valueField: 'value')
enum CaptainMode {
  offline('offline'),
  fullCar('full_car'),
  seats('seats'),
  unknown('unknown');

  const CaptainMode(this.value);
  final String value;

  bool get isOnline => this == CaptainMode.fullCar || this == CaptainMode.seats;
}

@JsonEnum(valueField: 'value')
enum RideStatus {
  scheduled('scheduled'),
  searching('searching'),
  accepted('accepted'),
  waitingDeparture('waiting_departure'),
  headingTo('heading_to'),
  arrived('arrived'),
  onboard('onboard'),
  inProgress('in_progress'),
  completed('completed'),
  expired('expired'),
  cancelledByRider('cancelled_by_rider'),
  cancelledByCaptain('cancelled_by_captain'),
  cancelledByAdmin('cancelled_by_admin'),
  noShow('no_show'),
  unknown('unknown');

  const RideStatus(this.value);
  final String value;

  static const Set<RideStatus> activeSet = {
    RideStatus.searching,
    RideStatus.accepted,
    RideStatus.waitingDeparture,
    RideStatus.headingTo,
    RideStatus.arrived,
    RideStatus.onboard,
    RideStatus.inProgress,
  };

  static const Set<RideStatus> terminalSet = {
    RideStatus.completed,
    RideStatus.expired,
    RideStatus.cancelledByRider,
    RideStatus.cancelledByCaptain,
    RideStatus.cancelledByAdmin,
    RideStatus.noShow,
  };

  bool get isActive => activeSet.contains(this);
  bool get isTerminal => terminalSet.contains(this);
  bool get isCancelled =>
      this == RideStatus.cancelledByRider ||
      this == RideStatus.cancelledByCaptain ||
      this == RideStatus.cancelledByAdmin;
  bool get isSearching =>
      this == RideStatus.searching || this == RideStatus.scheduled;

  bool get allowsChat => const {
        RideStatus.accepted,
        RideStatus.waitingDeparture,
        RideStatus.headingTo,
        RideStatus.arrived,
        RideStatus.onboard,
        RideStatus.inProgress,
      }.contains(this);
}

@JsonEnum(valueField: 'value')
enum TripStatus {
  open('open'),
  departed('departed'),
  inProgress('in_progress'),
  completed('completed'),
  cancelled('cancelled'),
  unknown('unknown');

  const TripStatus(this.value);
  final String value;

  bool get isActive =>
      this == TripStatus.open ||
      this == TripStatus.departed ||
      this == TripStatus.inProgress;

  bool get isDriving =>
      this == TripStatus.departed || this == TripStatus.inProgress;
}

@JsonEnum(valueField: 'value')
enum TripMode {
  fullCar('full_car'),
  seat('seat'),
  unknown('unknown');

  const TripMode(this.value);
  final String value;

  bool get isSeat => this == TripMode.seat;
}

@JsonEnum(valueField: 'value')
enum OfferResponse {
  pending('pending'),
  accepted('accepted'),
  rejected('rejected'),
  timeout('timeout'),
  takenByOther('taken_by_other'),
  cancelled('cancelled'),
  unknown('unknown');

  const OfferResponse(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum PaymentMethod {
  cash('cash'),
  wallet('wallet'),
  unknown('unknown');

  const PaymentMethod(this.value);
  final String value;

  bool get isWallet => this == PaymentMethod.wallet;
}

@JsonEnum(valueField: 'value')
enum PaymentStatus {
  pending('pending'),
  held('held'),
  paid('paid'),
  refunded('refunded'),
  unknown('unknown');

  const PaymentStatus(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum ActorType {
  rider('rider'),
  captain('captain'),
  admin('admin'),
  system('system'),
  unknown('unknown');

  const ActorType(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum AccountStatus {
  pending('pending'),
  approved('approved'),
  rejected('rejected'),
  unknown('unknown');

  const AccountStatus(this.value);
  final String value;

  bool get isApproved => this == AccountStatus.approved;
}

@JsonEnum(valueField: 'value')
enum ApprovalStatus {
  pending('pending'),
  approved('approved'),
  rejected('rejected'),
  unknown('unknown');

  const ApprovalStatus(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum LedgerReason {
  commissionHold('commission_hold'),
  commissionConfirm('commission_confirm'),
  commissionRelease('commission_release'),
  rideHold('ride_hold'),
  rideCapture('ride_capture'),
  rideRelease('ride_release'),
  rechargeCode('recharge_code'),
  rechargeBank('recharge_bank'),
  withdrawalHold('withdrawal_hold'),
  withdrawalPaid('withdrawal_paid'),
  withdrawalRefund('withdrawal_refund'),
  adminAdjustment('admin_adjustment'),
  mailCommission('mail_commission'),
  mailPayment('mail_payment'),
  unknown('unknown');

  const LedgerReason(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum LedgerDirection {
  credit('credit'),
  debit('debit'),
  unknown('unknown');

  const LedgerDirection(this.value);
  final String value;

  bool get isCredit => this == LedgerDirection.credit;
}

@JsonEnum(valueField: 'value')
enum LedgerStatus {
  completed('completed'),
  pending('pending'),
  reversed('reversed'),
  unknown('unknown');

  const LedgerStatus(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum RequestStatus {
  pending('pending'),
  approved('approved'),
  rejected('rejected'),
  paid('paid'),
  unknown('unknown');

  const RequestStatus(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum TicketStatus {
  open('open'),
  inProgress('in_progress'),
  resolved('resolved'),
  closed('closed'),
  unknown('unknown');

  const TicketStatus(this.value);
  final String value;

  bool get acceptsReply => this != TicketStatus.closed;
}

@JsonEnum(valueField: 'value')
enum MailStatus {
  pending('pending'),
  accepted('accepted'),
  pickedUp('picked_up'),
  delivered('delivered'),
  cancelled('cancelled'),
  unknown('unknown');

  const MailStatus(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum MailTrackingStatus {
  headingToPickup('heading_to_pickup'),
  arrivedAtPickup('arrived_at_pickup'),
  pickedUp('picked_up'),
  headingToDelivery('heading_to_delivery'),
  arrivedAtDelivery('arrived_at_delivery'),
  unknown('unknown');

  const MailTrackingStatus(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum PaymentParty {
  sender('sender'),
  receiver('receiver'),
  unknown('unknown');

  const PaymentParty(this.value);
  final String value;
}

@JsonEnum(valueField: 'value')
enum TripRideAction {
  headingTo('heading_to'),
  arrived('arrived'),
  onboard('onboard'),
  noShow('no_show'),
  dropped('dropped');

  const TripRideAction(this.value);
  final String value;
}
