import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'wallet_provider.dart';
import 'widgets/paged_list_view.dart';

class RechargeRequestsScreen extends ConsumerWidget {
  const RechargeRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requests = ref.watch(rechargeRequestsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('طلبات الشحن')),
      body: requests.when(
        loading: () => const SkeletonList(),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(rechargeRequestsProvider),
        ),
        data: (state) => PagedListView<RechargeRequest>(
          state: state,
          itemBuilder: (context, request) => _RequestTile(request: request),
          onLoadMore: () =>
              ref.read(rechargeRequestsProvider.notifier).loadMore(),
          onRefresh: () async {
            final error =
                await ref.read(rechargeRequestsProvider.notifier).refresh();
            if (error != null && context.mounted) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(error)));
            }
          },
          empty: const EmptyState(
            title: 'لا طلبات شحن',
            message: 'طلبات الشحن بتحويل بنكي تظهر هنا مع حالتها.',
            icon: Icons.pending_actions_outlined,
          ),
        ),
      ),
    );
  }
}

class _RequestTile extends StatelessWidget {
  const _RequestTile({required this.request});

  final RechargeRequest request;

  @override
  Widget build(BuildContext context) {
    final notes = request.adminNotes?.trim();
    final receipt = request.receiptUrl;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.lg,
        vertical: GarajiSpacing.xs,
      ),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(GarajiRadii.sm),
        child: SizedBox(
          width: 48,
          height: 48,
          child: receipt == null || receipt.isEmpty
              ? ColoredBox(
                  color: context.appSurfaceAlt,
                  child: const Icon(Icons.receipt_outlined),
                )
              : CachedNetworkImage(
                  imageUrl: receipt,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) => ColoredBox(
                    color: context.appSurfaceAlt,
                    child: const Icon(Icons.receipt_outlined),
                  ),
                ),
        ),
      ),
      title: Text(
        Money.iqd(request.amount),
        textDirection: TextDirection.rtl,
        style: GarajiText.number.copyWith(fontSize: 16),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (request.bankName != null) Text(request.bankName!),
          Text(
            GarajiDates.full(request.createdAt),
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
