import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';
import '../common/refs.dart';
import '../config/cancel_rules.dart';
import '../enums/enums.dart';

part 'mail.freezed.dart';
part 'mail.g.dart';

@freezed
abstract class MailQuote with _$MailQuote {
  const factory MailQuote({
    @IntFromJson() required int price,
    GovernorateRef? fromGovernorate,
    GovernorateRef? toGovernorate,
    @NullableNumFromJson() double? distanceKm,
  }) = _MailQuote;

  factory MailQuote.fromJson(Map<String, dynamic> json) =>
      _$MailQuoteFromJson(json);
}

@freezed
abstract class MailRequest with _$MailRequest {
  const factory MailRequest({
    @IntFromJson() required int id,
    @JsonKey(unknownEnumValue: MailStatus.unknown) required MailStatus status,
    @JsonKey(unknownEnumValue: MailTrackingStatus.unknown)
    MailTrackingStatus? trackingStatus,
    required RidePoint pickup,
    required RidePoint dropoff,
    GovernorateRef? fromGovernorate,
    GovernorateRef? toGovernorate,
    @Default('') String mailType,
    @IntFromJson() required int price,
    @JsonKey(unknownEnumValue: PaymentMethod.unknown)
    @Default(PaymentMethod.cash)
    PaymentMethod paymentMethod,
    @JsonKey(unknownEnumValue: PaymentParty.unknown)
    @Default(PaymentParty.sender)
    PaymentParty paymentParty,
    @Default('') String receiverName,
    @Default('') String receiverPhone,
    @NullableDateTimeIsoConverter() DateTime? deliveryDate,
    String? notes,
    CaptainRef? captain,
    RiderRef? rider,
    String? verificationCode,
    @NullableIntFromJson() int? commissionAmount,
    @NullableIntFromJson() int? captainEarnings,
    @JsonKey(unknownEnumValue: ActorType.unknown) ActorType? cancelledBy,
    @DateTimeIsoConverter() required DateTime createdAt,
    @NullableDateTimeIsoConverter() DateTime? acceptedAt,
    @NullableDateTimeIsoConverter() DateTime? pickedUpAt,
    @NullableDateTimeIsoConverter() DateTime? deliveredAt,
  }) = _MailRequest;

  factory MailRequest.fromJson(Map<String, dynamic> json) =>
      _$MailRequestFromJson(json);

  const MailRequest._();

  bool get isActive =>
      status == MailStatus.pending ||
      status == MailStatus.accepted ||
      status == MailStatus.pickedUp;

  bool canCancelBy(CancelRules rules, CancelActor actor) =>
      rules.allows(CancelKind.mail, actor, status.value);
}
