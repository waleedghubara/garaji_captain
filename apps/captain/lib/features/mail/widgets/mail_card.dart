import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../mail_policy.dart';

class AvailableMailCard extends StatelessWidget {
  const AvailableMailCard({
    required this.request,
    required this.onAccept,
    this.accepting = false,
    this.disabled = false,
    super.key,
  });

  final MailRequest request;
  final Future<void> Function() onAccept;

  final bool accepting;

  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: GarajiSpacing.md),
      shape: RoundedRectangleBorder(
        borderRadius: GarajiRadii.cardRadius,
        side: BorderSide(color: context.appBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(GarajiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.local_post_office_outlined, size: 20),
                const SizedBox(width: GarajiSpacing.sm),
                Expanded(
                  child: Text(
                    request.mailType.isEmpty ? 'طرد' : request.mailType,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                PriceTag(amount: request.price),
              ],
            ),
            const SizedBox(height: GarajiSpacing.sm),
            MailRouteLine(request: request),
            const SizedBox(height: GarajiSpacing.sm),
            Text(
              MailPolicy.payerLabel(request),
              style: GarajiText.body2.copyWith(color: context.appMuted),
            ),
            const SizedBox(height: GarajiSpacing.xs),
            Text(
              MailPolicy.commissionExplanation(request),
              style: GarajiText.caption.copyWith(color: context.appMuted),
            ),
            if (request.captainEarnings != null) ...[
              const SizedBox(height: GarajiSpacing.xs),
              Text(
                'صافيك ${Money.iqd(request.captainEarnings!)}',
                style: GarajiText.body2.copyWith(
                  color: context.palette.success,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
            const SizedBox(height: GarajiSpacing.md),
            PrimaryButton(
              label: 'قبول',
              icon: Icons.check,
              loading: accepting,
              onPressed: disabled ? null : onAccept,
            ),
          ],
        ),
      ),
    );
  }
}

class MyMailTile extends StatelessWidget {
  const MyMailTile({required this.request, required this.onTap, super.key});

  final MailRequest request;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: const Icon(Icons.local_post_office_outlined),
      title: Text(MailPolicy.routeLabel(request)),
      subtitle: Text(
        '${request.mailType.isEmpty ? 'طرد' : request.mailType} · '
        '${GarajiDates.dayMonth(request.createdAt)}',
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          StatusChip(
            label: StatusLabels.mail(request.status),
            color: StatusLabels.mailColor(request.status, context.palette),
          ),
          const SizedBox(height: GarajiSpacing.xs),
          Text(Money.iqd(request.price), style: GarajiText.caption),
        ],
      ),
    );
  }
}

class MailRouteLine extends StatelessWidget {
  const MailRouteLine({required this.request, super.key});

  final MailRequest request;

  @override
  Widget build(BuildContext context) {
    final from = request.fromGovernorate?.nameAr ?? request.pickup.address ?? '—';
    final to = request.toGovernorate?.nameAr ?? request.dropoff.address ?? '—';
    return Row(
      children: [
        Icon(Icons.trip_origin, size: 16, color: context.palette.success),
        const SizedBox(width: GarajiSpacing.xs),
        Expanded(child: Text(from, overflow: TextOverflow.ellipsis)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: GarajiSpacing.sm),
          child: Icon(Icons.arrow_back, size: 16),
        ),
        Icon(Icons.place, size: 16, color: context.palette.error),
        const SizedBox(width: GarajiSpacing.xs),
        Expanded(child: Text(to, overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}
