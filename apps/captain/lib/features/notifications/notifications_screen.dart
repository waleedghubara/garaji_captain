import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../push/deep_link_mapper.dart';
import '../../push/push_bootstrap.dart';
import '../wallet/widgets/paged_list_view.dart';
import 'notifications_provider.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications = ref.watch(notificationsProvider);
    final unread = ref.watch(notificationsProvider.notifier).unreadCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإشعارات'),
        actions: [
          IconButton(
            tooltip: 'إعدادات الإشعارات',
            icon: const Icon(Icons.tune),
            onPressed: () => context.push(Routes.notificationSettings),
          ),
          TextButton(
            onPressed: unread == 0
                ? null
                : () async {
                    final error =
                        await ref.read(notificationsProvider.notifier).markAllRead();
                    if (error != null && context.mounted) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(error)));
                    }
                  },
            child: const Text('تحديد الكل كمقروء'),
          ),
        ],
      ),
      body: notifications.when(
        loading: () => const SkeletonList(),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(notificationsProvider),
        ),
        data: (state) => PagedListView<NotificationItem>(
          state: state,
          itemBuilder: (context, item) => NotificationTile(
            item: item,
            onTap: () => _open(context, ref, item),
          ),
          onLoadMore: () => ref.read(notificationsProvider.notifier).loadMore(),
          onRefresh: () async {
            final error = await ref.read(notificationsProvider.notifier).refresh();
            if (error != null && context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
            }
          },
          empty: const EmptyState(
            title: 'لا إشعارات بعد',
            message: 'تحديثات رحلاتك ومحفظتك ورسائل الإدارة تظهر هنا.',
            icon: Icons.notifications_none,
          ),
        ),
      ),
    );
  }

  void _open(BuildContext context, WidgetRef ref, NotificationItem item) {
    final notifier = ref.read(notificationsProvider.notifier);
    if (!item.isRead) notifier.markRead(item.id);
    final data = <String, dynamic>{...item.pushData, 'type': item.type};
    final router = GoRouter.of(context);
    final action = DeepLinkMapper.route(data);
    if (action is Navigate && action.path == Routes.notifications) return;
    DeepLinkExecutor.ofWidgetRef(ref, router).follow(data);
  }
}

class NotificationTile extends StatelessWidget {
  const NotificationTile({required this.item, required this.onTap, super.key});

  final NotificationItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final unread = !item.isRead;
    return ListTile(
      onTap: onTap,
      leading: Icon(
        _iconFor(item.type),
        color: unread ? Theme.of(context).colorScheme.primary : context.appMuted,
      ),
      title: Text(
        item.title,
        style: TextStyle(fontWeight: unread ? FontWeight.w800 : FontWeight.w500),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if ((item.body ?? '').isNotEmpty) Text(item.body!, maxLines: 2, overflow: TextOverflow.ellipsis),
          Text(
            GarajiDates.ago(DateTime.now().difference(item.createdAt)),
            style: GarajiText.caption.copyWith(color: context.appMuted),
          ),
        ],
      ),
      trailing: unread
          ? Container(
              key: ValueKey('unread-${item.id}'),
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }

  static IconData _iconFor(String type) => switch (type) {
        'wallet_update' => Icons.account_balance_wallet_outlined,
        'account_status' => Icons.verified_user_outlined,
        'admin_broadcast' => Icons.campaign_outlined,
        'mail_request_new' || 'mail_request_update' => Icons.local_post_office_outlined,
        'chat_message' => Icons.chat_bubble_outline,
        'support_reply' => Icons.support_agent_outlined,
        _ => Icons.directions_car_outlined,
      };
}
