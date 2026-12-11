import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../mail/mail_offer_inbox.dart';
import '../../mail/mail_policy.dart';
import '../../offers/offer_inbox_provider.dart';

class PendingOfferBanner extends ConsumerWidget {
  const PendingOfferBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offer = ref.watch(offerInboxProvider).current;
    if (offer == null) {
      final mail = ref.watch(mailOfferProvider).current;
      if (mail == null) return const SizedBox.shrink();
      return _Banner(
        icon: Icons.local_post_office_outlined,
        text: 'طلب بريد — ${MailPolicy.routeLabel(mail)}'
            ' — صافي ${Money.iqd(mail.captainEarnings ?? mail.price)}',
        onTap: () => context.go(Routes.mailOffer(mail.id)),
      );
    }

    return _Banner(
      icon: Icons.notifications_active,
      text: 'طلب رحلة${offer.ride.tier == null ? '' : ' (${offer.ride.tier!.nameAr})'}'
          ' — صافي ${Money.iqd(offer.captainEarnings)}',
      onTap: () => context.go(Routes.offer(offer.offerId)),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.icon, required this.text, required this.onTap});

  final IconData icon;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: GarajiSpacing.sm),
      child: Material(
        color: context.palette.accent,
        borderRadius: GarajiRadii.cardRadius,
        child: InkWell(
          borderRadius: GarajiRadii.cardRadius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: GarajiSpacing.md,
              vertical: GarajiSpacing.sm,
            ),
            child: Row(
              children: [
                Icon(icon, color: context.palette.onAccent, size: 18),
                const SizedBox(width: GarajiSpacing.sm),
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(
                      color: context.palette.onAccent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Icon(Icons.chevron_right, color: context.palette.onAccent),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
