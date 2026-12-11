import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../wallet_policy.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({required this.summary, super.key});

  final WalletSummary summary;

  @override
  Widget build(BuildContext context) {
    final negative = summary.balance < 0;
    final lock = WalletPolicy.lockMessageFor(summary);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(GarajiSpacing.xl),
      decoration: BoxDecoration(
        color: context.appSurface,
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(
          color: lock != null ? context.palette.error : context.appBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الرصيد',
            style: GarajiText.body2.copyWith(color: context.appMuted),
          ),
          const SizedBox(height: GarajiSpacing.xs),
          PriceTag(
            amount: summary.balance,
            style: GarajiText.number.copyWith(fontSize: 34),
            color: negative ? context.palette.error : context.appText,
          ),
          const SizedBox(height: GarajiSpacing.md),
          Wrap(
            spacing: GarajiSpacing.lg,
            runSpacing: GarajiSpacing.xs,
            children: [
              if (summary.debtLimit > 0)
                _Detail(
                  label: 'حد المديونية',
                  value: Money.iqd(-summary.debtLimit),
                ),
              if (summary.pendingWithdrawals > 0)
                _Detail(
                  label: 'سحب قيد المعالجة',
                  value: Money.iqd(summary.pendingWithdrawals),
                ),
            ],
          ),
          if (lock != null) ...[
            const SizedBox(height: GarajiSpacing.lg),
            _LockBanner(message: lock),
          ],
        ],
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: GarajiText.caption.copyWith(color: context.appMuted)),
        const SizedBox(width: GarajiSpacing.xs),
        Text(
          value,
          textDirection: TextDirection.rtl,
          style: GarajiText.caption.copyWith(
            color: context.appText,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _LockBanner extends StatelessWidget {
  const _LockBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.palette.error.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(GarajiRadii.sm),
      ),
      child: Row(
        children: [
          Icon(Icons.lock_outline, color: context.palette.error),
          const SizedBox(width: GarajiSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: GarajiText.body2.copyWith(
                color: context.palette.error,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
