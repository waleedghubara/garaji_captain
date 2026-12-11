import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';
import '../enums/enums.dart';

part 'support.freezed.dart';
part 'support.g.dart';

@freezed
abstract class SupportReply with _$SupportReply {
  const factory SupportReply({
    @IntFromJson() required int id,
    required String senderType,
    required String message,
    @DateTimeIsoConverter() required DateTime createdAt,
  }) = _SupportReply;

  factory SupportReply.fromJson(Map<String, dynamic> json) =>
      _$SupportReplyFromJson(json);

  const SupportReply._();

  bool get isFromAdmin => senderType == 'admin';
}

@freezed
abstract class SupportTicket with _$SupportTicket {
  const factory SupportTicket({
    @IntFromJson() required int id,
    required String category,
    required String subject,
    String? description,
    String? priority,
    @JsonKey(unknownEnumValue: TicketStatus.unknown)
    @Default(TicketStatus.open)
    TicketStatus status,
    String? adminResponse,
    @DateTimeIsoConverter() required DateTime createdAt,
    @Default(<SupportReply>[]) List<SupportReply> replies,
  }) = _SupportTicket;

  factory SupportTicket.fromJson(Map<String, dynamic> json) =>
      _$SupportTicketFromJson(json);

  const SupportTicket._();

  bool get canReply => status.acceptsReply;
}
