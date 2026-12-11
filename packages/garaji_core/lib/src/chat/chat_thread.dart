import '../models/rides/chat_message.dart';

class PendingMessage {
  const PendingMessage({
    required this.localId,
    required this.at,
    this.text,
    this.templateKey,
    this.failed = false,
  });

  final String localId;

  final DateTime at;
  final String? text;
  final String? templateKey;

  final bool failed;

  PendingMessage copyWith({bool? failed}) => PendingMessage(
        localId: localId,
        at: at,
        text: text,
        templateKey: templateKey,
        failed: failed ?? this.failed,
      );
}

class ChatThread {
  const ChatThread({
    required this.otherSide,
    this.messages = const [],
    this.pending = const [],
    this.lastSeenId = 0,
    this.closed = false,
  });

  final String otherSide;

  final List<ChatMessage> messages;

  final List<PendingMessage> pending;

  final int lastSeenId;

  final bool closed;

  int get lastId => messages.isEmpty ? 0 : messages.last.id;

  int get unread => messages
      .where((m) => m.senderType == otherSide && m.id > lastSeenId)
      .length;

  bool get hasFailed => pending.any((m) => m.failed);

  ChatThread merge(List<ChatMessage> incoming) {
    if (incoming.isEmpty) return this;

    final byId = <int, ChatMessage>{
      for (final message in messages) message.id: message,
      for (final message in incoming) message.id: message,
    };

    final merged = byId.values.toList()..sort((a, b) => a.id.compareTo(b.id));

    return _copy(messages: List.unmodifiable(merged));
  }

  ChatThread addPending(PendingMessage message) =>
      _copy(pending: List.unmodifiable([...pending, message]));

  ChatThread resolvePending(String localId, ChatMessage confirmed) => merge(
        [confirmed],
      )._copy(
        pending: List.unmodifiable(
          pending.where((m) => m.localId != localId),
        ),
      );

  ChatThread failPending(String localId) => _copy(
        pending: List.unmodifiable([
          for (final message in pending)
            if (message.localId == localId) message.copyWith(failed: true)
            else message,
        ]),
      );

  ChatThread dropPending(String localId) => _copy(
        pending: List.unmodifiable(
          pending.where((m) => m.localId != localId),
        ),
      );

  ChatThread markSeen() =>
      lastId <= lastSeenId ? this : _copy(lastSeenId: lastId);

  ChatThread close() => closed ? this : _copy(closed: true);

  ChatThread _copy({
    List<ChatMessage>? messages,
    List<PendingMessage>? pending,
    int? lastSeenId,
    bool? closed,
  }) =>
      ChatThread(
        otherSide: otherSide,
        messages: messages ?? this.messages,
        pending: pending ?? this.pending,
        lastSeenId: lastSeenId ?? this.lastSeenId,
        closed: closed ?? this.closed,
      );
}
