import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'wallet_provider.dart';
import 'widgets/ledger_tile.dart';
import 'widgets/paged_list_view.dart';

class LedgerScreen extends ConsumerWidget {
  const LedgerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ledger = ref.watch(ledgerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('سجل العمليات')),
      body: ledger.when(
        loading: () => const SkeletonList(),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(ledgerProvider),
        ),
        data: (state) => PagedListView<LedgerEntry>(
          state: state,
          itemBuilder: (context, entry) => LedgerTile(entry: entry),
          onLoadMore: () => ref.read(ledgerProvider.notifier).loadMore(),
          onRefresh: () => _refresh(context, ref),
          empty: const EmptyState(
            title: 'لا حركات بعد',
            message: 'ستظهر هنا كل حركة على محفظتك: شحن، وعمولات، وسحب.',
            icon: Icons.receipt_long_outlined,
          ),
        ),
      ),
    );
  }

  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    final error = await ref.read(ledgerProvider.notifier).refresh();
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    }
  }
}
