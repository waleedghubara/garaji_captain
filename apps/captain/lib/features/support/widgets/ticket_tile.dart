import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../support_policy.dart';

class TicketTile extends StatelessWidget {
  const TicketTile({required this.ticket, required this.onTap, super.key});

  final SupportTicket ticket;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = SupportPolicy.statusColor(ticket.status, context.palette);

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: GarajiSpacing.lg,
        vertical: GarajiSpacing.xs,
      ),
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.12),
        foregroundColor: color,
        child: const Icon(Icons.support_agent_outlined, size: 20),
      ),
      title: Text(
        ticket.subject,
        style: GarajiText.body1.copyWith(fontWeight: FontWeight.w700),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            SupportPolicy.categoryLabel(ticket.category),
            style: GarajiText.caption,
          ),
          if (SupportPolicy.hasRealDate(ticket.createdAt))
            Text(
              GarajiDates.full(ticket.createdAt),
              style: GarajiText.caption.copyWith(color: context.appMuted),
            ),
        ],
      ),
      trailing: StatusChip(
        label: StatusLabels.ticket(ticket.status),
        color: color,
      ),
    );
  }
}
