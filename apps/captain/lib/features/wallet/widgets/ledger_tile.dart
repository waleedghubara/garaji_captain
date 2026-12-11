import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../wallet_policy.dart';

class LedgerTile extends StatelessWidget {
  const LedgerTile({required this.entry, super.key});

  final LedgerEntry entry;

  @override
  Widget build(BuildContext context) {
    final color = LedgerPresentation.color(entry, muted: context.appMuted, palette: context.palette);
    final status = LedgerPresentation.statusLabel(entry);
    final description = entry.description?.trim();

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.lg,
        vertical: GarajiSpacing.xs,
      ),
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.12),
        foregroundColor: color,
        child: Icon(LedgerPresentation.icon(entry), size: 20),
      ),
      title: Row(
        children: [
          Flexible(
            child: Text(
              StatusLabels.ledgerReason(entry.reason),
              style: GarajiText.body1.copyWith(fontWeight: FontWeight.w700),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (status != null) ...[
            const SizedBox(width: GarajiSpacing.sm),
            StatusChip(label: status, color: context.appMuted),
          ],
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (description != null && description.isNotEmpty)
            Text(description, style: GarajiText.caption),
          Text(
            GarajiDates.full(entry.createdAt),
            style: GarajiText.caption.copyWith(color: context.appMuted),
          ),
        ],
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            LedgerPresentation.amountText(entry),
            textDirection: TextDirection.rtl,
            style: GarajiText.number.copyWith(color: color, fontSize: 16),
          ),
          Text(
            'الرصيد ${Money.iqd(entry.balanceAfter)}',
            textDirection: TextDirection.rtl,
            style: GarajiText.caption.copyWith(color: context.appMuted),
          ),
        ],
      ),
    );
  }
}
