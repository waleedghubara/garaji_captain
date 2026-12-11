import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import 'wallet_provider.dart';
import 'widgets/balance_card.dart';

class WalletScreen extends ConsumerWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wallet = ref.watch(walletProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('المحفظة')),
      body: wallet.when(
        loading: () => const SkeletonList(itemCount: 3, itemHeight: 120),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () async => ref.invalidate(walletProvider),
        ),
        data: (summary) => RefreshIndicator(
          onRefresh: () => _refresh(context, ref),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(GarajiSpacing.lg),
            children: [
              BalanceCard(summary: summary),
              const SizedBox(height: GarajiSpacing.xl),
              _Actions(locked: summary.isLocked),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    final error = await ref.read(walletProvider.notifier).refresh();
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
    }
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.locked});

  final bool locked;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: GarajiSpacing.md,
      crossAxisSpacing: GarajiSpacing.md,
      childAspectRatio: 1.7,
      children: [
        _ActionTile(
          icon: Icons.qr_code_2,
          label: 'شحن بالكود',
          highlight: locked ? primary : null,
          onTap: () => context.push(Routes.walletRechargeCode),
        ),
        _ActionTile(
          icon: Icons.account_balance_outlined,
          label: 'شحن بتحويل بنكي',
          highlight: locked ? primary : null,
          onTap: () => context.push(Routes.walletRechargeBank),
        ),
        _ActionTile(
          icon: Icons.outbox_outlined,
          label: 'طلب سحب',
          onTap: () => context.push(Routes.walletNewWithdrawal),
        ),
        _ActionTile(
          icon: Icons.receipt_long_outlined,
          label: 'سجل العمليات',
          onTap: () => context.push(Routes.walletLedger),
        ),
        _ActionTile(
          icon: Icons.pending_actions_outlined,
          label: 'طلبات الشحن',
          onTap: () => context.push(Routes.walletRechargeRequests),
        ),
        _ActionTile(
          icon: Icons.history,
          label: 'طلبات السحب',
          onTap: () => context.push(Routes.walletWithdrawals),
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.highlight,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  final Color? highlight;

  @override
  Widget build(BuildContext context) {
    final color = highlight ?? context.appText;

    return Material(
      color: highlight != null
          ? highlight!.withValues(alpha: 0.10)
          : context.appSurface,
      borderRadius: GarajiRadii.cardRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: GarajiRadii.cardRadius,
        child: Container(
          padding: const EdgeInsets.all(GarajiSpacing.md),
          decoration: BoxDecoration(
            borderRadius: GarajiRadii.cardRadius,
            border: Border.all(color: highlight ?? context.appBorder),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: GarajiSpacing.sm),
              Text(
                label,
                textAlign: TextAlign.center,
                style: GarajiText.body2.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
