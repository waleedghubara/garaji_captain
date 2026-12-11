import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';

part 'chat_message.freezed.dart';
part 'chat_message.g.dart';

@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    @IntFromJson() required int id,
    @IntFromJson() required int rideId,
    required String senderType,
    @NullableIntFromJson() int? senderId,
    String? text,
    String? templateKey,
    @DateTimeIsoConverter() required DateTime createdAt,
    @NullableDateTimeIsoConverter() DateTime? readAt,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);

  const ChatMessage._();

  bool get isFromRider => senderType == 'rider';
  bool get isFromCaptain => senderType == 'captain';
}
