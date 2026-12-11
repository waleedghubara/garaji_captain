import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../home/captain_status_provider.dart';
import '../wallet/widgets/paged_list_view.dart';
import 'mail_policy.dart';
import 'mail_provider.dart';
import 'widgets/mail_card.dart';

class MailHomeScreen extends ConsumerWidget {
  const MailHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(mailFeatureProvider)) {
      return Scaffold(
        appBar: AppBar(title: const Text('توصيل البريد')),
        body: const EmptyState(
          title: 'خدمة البريد غير مفعّلة حالياً',
          message: 'ستُفعَّل من الإدارة وتظهر هنا طلبات التوصيل في محافظتك.',
          icon: Icons.local_post_office_outlined,
        ),
      );
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('توصيل البريد'),
          bottom: const TabBar(tabs: [Tab(text: 'المتاح'), Tab(text: 'بريدي')]),
        ),
        body: const TabBarView(children: [AvailableMailTab(), MyMailTab()]),
      ),
    );
  }
}

class AvailableMailTab extends ConsumerStatefulWidget {
  const AvailableMailTab({super.key});

  @override
  ConsumerState<AvailableMailTab> createState() => _AvailableMailTabState();
}

class _AvailableMailTabState extends ConsumerState<AvailableMailTab> {
  AvailableMailNotifier? _polling;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final notifier = ref.read(availableMailProvider.notifier);
      _polling = notifier;
      notifier.startPolling();
    });
  }

  @override
  void dispose() {
    _polling?.stopPolling();
    super.dispose();
  }

  Future<void> _accept(MailRequest request) async {
    final outcome = await ref.read(availableMailProvider.notifier).accept(request.id);
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    switch (outcome) {
      case MailUpdated(:final request):
        messenger.showSnackBar(const SnackBar(content: Text('تم قبول الطلب')));
        unawaited(context.push(Routes.mailDetails(request.id)));
      case MailTaken():
        messenger.showSnackBar(const SnackBar(content: Text(MailPolicy.takenMessageAr)));
      case MailRejected(:final messageAr):
        messenger.showSnackBar(SnackBar(content: Text(messageAr)));
      case MailWrongCode():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final available = ref.watch(availableMailProvider);
    final accepting = ref.watch(availableMailProvider.notifier).accepting;
    final mode = ref.watch(captainStatusProvider).value?.mode ?? CaptainMode.offline;
    final vehicles = ref.watch(captainVehiclesProvider).value ?? const <Vehicle>[];
    final empty = MailPolicy.availableEmpty(
      mode: mode,
      servesMail: vehicles.isEmpty || vehicles.any((vehicle) => vehicle.isApproved && vehicle.servesMail),
    );

    return available.when(
      loading: () => const SkeletonList(itemHeight: 200),
      error: (error, _) => ErrorView(
        error: error,
        onRetry: () async => ref.invalidate(availableMailProvider),
      ),
      data: (items) => RefreshIndicator(
        onRefresh: () async {
          final error = await ref.read(availableMailProvider.notifier).refresh();
          if (error != null && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
          }
        },
        child: items.isEmpty
            ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 120),
                  EmptyState(
                    title: empty.title,
                    message: empty.message,
                    icon: Icons.local_post_office_outlined,
                  ),
                ],
              )
            : ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(GarajiSpacing.lg),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final request = items[index];
                  return AvailableMailCard(
                    request: request,
                    accepting: accepting == request.id,
                    disabled: accepting != null && accepting != request.id,
                    onAccept: () => _accept(request),
                  );
                },
              ),
      ),
    );
  }
}

class MyMailTab extends ConsumerStatefulWidget {
  const MyMailTab({super.key});

  @override
  ConsumerState<MyMailTab> createState() => _MyMailTabState();
}

class _MyMailTabState extends ConsumerState<MyMailTab> {
  MyMailFilter _filter = MyMailFilter.all;

  @override
  Widget build(BuildContext context) {
    final provider = myMailProvider(_filter);
    final requests = ref.watch(provider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            GarajiSpacing.lg,
            GarajiSpacing.md,
            GarajiSpacing.lg,
            GarajiSpacing.xs,
          ),
          child: SegmentedButton<MyMailFilter>(
            segments: [
              for (final filter in MyMailFilter.values)
                ButtonSegment(value: filter, label: Text(filter.labelAr)),
            ],
            selected: {_filter},
            showSelectedIcon: false,
            onSelectionChanged: (selection) => setState(() => _filter = selection.first),
          ),
        ),
        Expanded(
          child: requests.when(
            loading: () => const SkeletonList(),
            error: (error, _) => ErrorView(
              error: error,
              onRetry: () async => ref.invalidate(provider),
            ),
            data: (state) => PagedListView<MailRequest>(
              state: state,
              itemBuilder: (context, request) => MyMailTile(
                request: request,
                onTap: () => context.push(Routes.mailDetails(request.id)),
              ),
              onLoadMore: () => ref.read(provider.notifier).loadMore(),
              onRefresh: () async {
                final error = await ref.read(provider.notifier).refresh();
                if (error != null && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
                }
              },
              empty: EmptyState(
                title: switch (_filter) {
                  MyMailFilter.all => 'لا طلبات بريد بعد',
                  MyMailFilter.delivered => 'لا توصيلات مسلَّمة',
                  MyMailFilter.cancelled => 'لا طلبات ملغاة',
                },
                message: 'كل طلبٍ تقبله يظهر هنا بحالته وأرباحه.',
                icon: Icons.local_post_office_outlined,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
