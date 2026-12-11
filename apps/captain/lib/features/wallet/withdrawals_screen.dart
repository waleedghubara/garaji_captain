import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import 'wallet_provider.dart';
import 'widgets/paged_list_view.dart';

class WithdrawalsScreen extends ConsumerWidget {
  const WithdrawalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final withdrawals = ref.watch(withdrawalsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('طلبات السحب')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(Routes.walletNewWithdrawal),
        icon: const Icon(Icons.add),
        label: const Text('طلب سحب'),
      ),
      body: withdrawals.when(
        loading: () => const SkeletonList(),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(withdrawalsProvider),
        ),
        data: (state) => PagedListView<WithdrawalRequest>(
          state: state,
          padding: const EdgeInsets.only(bottom: 88),
          itemBuilder: (context, request) => _WithdrawalTile(request: request),
          onLoadMore: () => ref.read(withdrawalsProvider.notifier).loadMore(),
          onRefresh: () async {
            final error =
                await ref.read(withdrawalsProvider.notifier).refresh();
            if (error != null && context.mounted) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(error)));
            }
          },
          empty: const EmptyState(
            title: 'لا طلبات سحب',
            message: 'اطلب سحب أرباحك إلى حسابك المصرفي من الزرّ أدناه.',
            icon: Icons.outbox_outlined,
          ),
        ),
      ),
    );
  }
}

class _WithdrawalTile extends StatelessWidget {
  const _WithdrawalTile({required this.request});

  final WithdrawalRequest request;

  @override
  Widget build(BuildContext context) {
    final notes = request.adminNotes?.trim();
    final processed = request.processedAt;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.lg,
        vertical: GarajiSpacing.xs,
      ),
      leading: CircleAvatar(
        backgroundColor:
            StatusLabels.requestColor(request.status, context.palette).withValues(alpha: 0.12),
        foregroundColor: StatusLabels.requestColor(request.status, context.palette),
        child: const Icon(Icons.account_balance_outlined, size: 20),
      ),
      title: Text(
        Money.iqd(request.amount),
        textDirection: TextDirection.rtl,
        style: GarajiText.number.copyWith(fontSize: 16),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${request.bankName} · ${request.accountNumber}'),
          Text(
            processed == null
                ? GarajiDates.full(request.createdAt)
                : 'عولج ${GarajiDates.full(processed)}',
            style: GarajiText.caption.copyWith(color: context.appMuted),
          ),
          if (notes != null && notes.isNotEmpty)
            Text(
              notes,
              style: GarajiText.caption.copyWith(
                color: request.status == RequestStatus.rejected
                    ? context.palette.error
                    : context.appText,
              ),
            ),
        ],
      ),
      trailing: StatusChip.request(request.status),
    );
  }
}
