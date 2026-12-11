// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support.dart';

_SupportReply _$SupportReplyFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_SupportReply', json, ($checkedConvert) {
  final val = _SupportReply(
    id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
    senderType: $checkedConvert('sender_type', (v) => v as String),
    message: $checkedConvert('message', (v) => v as String),
    createdAt: $checkedConvert(
      'created_at',
      (v) => const DateTimeIsoConverter().fromJson(v),
    ),
  );
  return val;
}, fieldKeyMap: const {'senderType': 'sender_type', 'createdAt': 'created_at'});

Map<String, dynamic> _$SupportReplyToJson(_SupportReply instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'sender_type': instance.senderType,
      'message': instance.message,
      'created_at': const DateTimeIsoConverter().toJson(instance.createdAt),
    };

_SupportTicket _$SupportTicketFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      '_SupportTicket',
      json,
      ($checkedConvert) {
        final val = _SupportTicket(
          id: $checkedConvert('id', (v) => const IntFromJson().fromJson(v)),
          category: $checkedConvert('category', (v) => v as String),
          subject: $checkedConvert('subject', (v) => v as String),
          description: $checkedConvert('description', (v) => v as String?),
          priority: $checkedConvert('priority', (v) => v as String?),
          status: $checkedConvert(
            'status',
            (v) =>
                $enumDecodeNullable(
                  _$TicketStatusEnumMap,
                  v,
                  unknownValue: TicketStatus.unknown,
                ) ??
                TicketStatus.open,
          ),
          adminResponse: $checkedConvert('admin_response', (v) => v as String?),
          createdAt: $checkedConvert(
            'created_at',
            (v) => const DateTimeIsoConverter().fromJson(v),
          ),
          replies: $checkedConvert(
            'replies',
            (v) =>
                (v as List<dynamic>?)
                    ?.map(
                      (e) => SupportReply.fromJson(e as Map<String, dynamic>),
                    )
                    .toList() ??
                const <SupportReply>[],
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'adminResponse': 'admin_response',
        'createdAt': 'created_at',
      },
    );

Map<String, dynamic> _$SupportTicketToJson(_SupportTicket instance) =>
    <String, dynamic>{
      'id': const IntFromJson().toJson(instance.id),
      'category': instance.category,
      'subject': instance.subject,
      'description': instance.description,
      'priority': instance.priority,
      'status': _$TicketStatusEnumMap[instance.status]!,
      'admin_response': instance.adminResponse,
      'created_at': const DateTimeIsoConverter().toJson(instance.createdAt),
      'replies': instance.replies.map((e) => e.toJson()).toList(),
    };

const _$TicketStatusEnumMap = {
  TicketStatus.open: 'open',
  TicketStatus.inProgress: 'in_progress',
  TicketStatus.resolved: 'resolved',
  TicketStatus.closed: 'closed',
  TicketStatus.unknown: 'unknown',
};
