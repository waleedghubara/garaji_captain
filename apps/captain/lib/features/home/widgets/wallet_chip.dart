import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../captain_status_provider.dart';

class WalletChip extends ConsumerWidget {
  const WalletChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(captainStatusProvider).value?.account;
    if (account == null) return const SizedBox.shrink();

    final locked = account.isWalletLocked;
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.primary,
      shape: const StadiumBorder(),
      elevation: 3,
      shadowColor: Colors.black26,
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => context.go(Routes.wallet),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: GarajiSpacing.lg,
            vertical: GarajiSpacing.md,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                locked ? Icons.lock_outline : Icons.account_balance_wallet_outlined,
                size: 20,
                color: colors.onPrimary,
              ),
              const SizedBox(width: GarajiSpacing.sm),
              Text(
                Money.iqd(account.walletBalance),
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
