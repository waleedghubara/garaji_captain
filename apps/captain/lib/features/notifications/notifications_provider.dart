import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../shared/paged_notifier.dart';

class NotificationsNotifier extends PagedNotifier<NotificationItem> {
  StreamSubscription<PushEvent>? _push;

  @override
  Future<PagedState<NotificationItem>> build() {
    _push = ref
        .read(pushBusProvider)
        .stream
        .where((event) => !silentPushTypes.contains(event.type))
        .listen((_) => unawaited(refresh()));
    ref.onDispose(() => _push?.cancel());
    return super.build();
  }

  @override
  Future<Paginated<NotificationItem>> fetch(int page) =>
      ref.read(notificationsApiProvider).list(page: page);

  @override
  Object keyOf(NotificationItem item) => item.id;

  int get unreadCount => state.value?.items.where((n) => !n.isRead).length ?? 0;

  Future<void> markRead(int id) async {
    _patch((item) => item.id == id ? item.copyWith(isRead: true) : item);
    try {
      await ref.read(notificationsApiProvider).markRead(id);
    } catch (_) {
    }
  }

  Future<String?> markAllRead() async {
    try {
      await ref.read(notificationsApiProvider).markAllRead();
      if (ref.mounted) _patch((item) => item.copyWith(isRead: true));
      return null;
    } catch (error) {
      return ErrorView.messageFor(error);
    }
  }

  void _patch(NotificationItem Function(NotificationItem) change) {
    final current = state.value;
    if (current == null) return;
    state = AsyncValue.data(
      PagedState(
        items: current.items.map(change).toList(),
        page: current.page,
        loadingMore: current.loadingMore,
        loadMoreError: current.loadMoreError,
      ),
    );
  }
}

final notificationsProvider =
    AsyncNotifierProvider<NotificationsNotifier, PagedState<NotificationItem>>(
  NotificationsNotifier.new,
);
