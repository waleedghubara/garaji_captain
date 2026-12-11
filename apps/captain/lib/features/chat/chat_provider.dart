import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'chat_seen_store.dart';

final chatSeenStoreProvider = FutureProvider<ChatSeenStore>(
  (ref) => ChatSeenStore.open(),
);

typedef SendOutcome = String?;

class ChatNotifier extends AsyncNotifier<ChatThread> {
  ChatNotifier(this.rideId);

  final int rideId;

  Poller? _poller;
  StreamSubscription<PushEvent>? _push;
  var _sequence = 0;

  @override
  Future<ChatThread> build() async {
    final api = ref.read(ridesApiProvider);

    _push = ref
        .read(pushBusProvider)
        .of<ChatMessageEvent>()
        .where((event) => event.rideId == rideId)
        .listen((_) => _poller?.pokeNow());

    ref.onDispose(() {
      _push?.cancel();
      _poller?.dispose();
    });

    final seen = await ref.read(chatSeenStoreProvider.future);
    final messages = await api.messages(rideId);

    return ChatThread(
      otherSide: 'rider',
      lastSeenId: seen.lastSeen(rideId),
    ).merge(messages);
  }

  void startPolling() {
    _poller?.dispose();
    _poller = Poller(
      task: refresh,
      interval: () => const Duration(seconds: 3),
    )..start(immediate: false);
  }

  void stopPolling() {
    _poller?.dispose();
    _poller = null;
  }

  Future<void> refresh() async {
    final current = state.value;
    if (current == null) return;

    final incoming = await ref.read(ridesApiProvider).messages(
          rideId,
          afterId: current.lastId,
        );
    if (!ref.mounted || incoming.isEmpty) return;

    state = AsyncValue.data(current.merge(incoming));
  }

  Future<void> markSeen() async {
    final current = state.value;
    if (current == null || current.lastId <= current.lastSeenId) return;

    state = AsyncValue.data(current.markSeen());
    final seen = await ref.read(chatSeenStoreProvider.future);
    await seen.setLastSeen(rideId, current.lastId);
  }

  Future<SendOutcome> send({String? text, String? templateKey}) async {
    final current = state.value;
    if (current == null || current.closed) return ChatPolicy.closedMessageAr;

    final localId = 'local-${_sequence++}';
    final pending = PendingMessage(
      localId: localId,
      at: ref.read(serverClockProvider).now(),
      text: text,
      templateKey: templateKey,
    );

    state = AsyncValue.data(current.addPending(pending));

    try {
      final confirmed = await ref.read(ridesApiProvider).sendMessage(
            rideId,
            text: text,
            templateKey: templateKey,
          );
      if (!ref.mounted) return null;

      state = AsyncValue.data(
        (state.value ?? current).resolvePending(localId, confirmed),
      );
      return null;
    } on ApiException catch (error) {
      if (!ref.mounted) return null;

      final thread = state.value ?? current;
      if (error.hasCode(ErrorCodes.chatClosed)) {
        state = AsyncValue.data(thread.dropPending(localId).close());
        return ChatPolicy.closedMessageAr;
      }

      state = AsyncValue.data(thread.failPending(localId));
      return ErrorView.messageFor(error);
    }
  }

  Future<SendOutcome> retry(PendingMessage message) async {
    final current = state.value;
    if (current == null) return null;

    state = AsyncValue.data(current.dropPending(message.localId));
    return send(text: message.text, templateKey: message.templateKey);
  }

  void closeFor(RideStatus status) {
    final current = state.value;
    if (current == null || ChatPolicy.isOpen(status) || current.closed) return;
    state = AsyncValue.data(current.close());
  }
}

final chatProvider =
    AsyncNotifierProvider.family<ChatNotifier, ChatThread, int>(
  ChatNotifier.new,
);
