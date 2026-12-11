// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message.dart';

_ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_ChatMessage',
  json,
  ($checkedConvert) {
    final val = _ChatMessage(
      id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
      rideId: $checkedConvert(
        'ride_id',
        (v) => const IntFromJson().fromJson(v),
      ),
      senderType: $checkedConvert('sender_type', (v) => v as String),
      senderId: $checkedConvert(
        'sender_id',
        (v) => const NullableIntFromJson().fromJson(v),
      ),
      text: $checkedConvert('text', (v) => v as String?),
      templateKey: $checkedConvert('template_key', (v) => v as String?),
      createdAt: $checkedConvert(
        'created_at',
        (v) => const DateTimeIsoConverter().fromJson(v),
      ),
      readAt: $checkedConvert(
        'read_at',
        (v) => const NullableDateTimeIsoConverter().fromJson(v),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'rideId': 'ride_id',
    'senderType': 'sender_type',
    'senderId': 'sender_id',
    'templateKey': 'template_key',
    'createdAt': 'created_at',
    'readAt': 'read_at',
  },
);

Map<String, dynamic> _$ChatMessageToJson(_ChatMessage instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'ride_id': const IntFromJson().toJson(instance.rideId),
      'sender_type': instance.senderType,
      'sender_id': const NullableIntFromJson().toJson(instance.senderId),
      'text': instance.text,
      'template_key': instance.templateKey,
      'created_at': const DateTimeIsoConverter().toJson(instance.createdAt),
      'read_at': const NullableDateTimeIsoConverter().toJson(instance.readAt),
    };
