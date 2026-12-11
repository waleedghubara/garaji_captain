import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../app/session_actions.dart';
import '../account/captain_profile_provider.dart';
import '../mail/mail_provider.dart';
import 'profile_policy.dart';
import 'widgets/theme_mode_tile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final captain = ref.watch(captainProfileProvider);
    final mailOn = ref.watch(mailFeatureProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('حسابي')),
      body: RefreshIndicator(
        onRefresh: () async {
          try {
            await refreshCaptainProfile(ref.read(authControllerProvider));
          } catch (error) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(ErrorView.messageFor(error))),
              );
            }
          }
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: GarajiSpacing.lg),
          children: [
            if (captain != null) _Header(captain: captain),
            const SizedBox(height: GarajiSpacing.lg),
            _Row(
              icon: Icons.edit_outlined,
              label: 'تعديل الملف الشخصي',
              onTap: () => context.push(Routes.profileEdit),
            ),
            _Row(
              icon: Icons.directions_car_outlined,
              label: 'المركبات',
              onTap: () => context.push(Routes.vehicles),
            ),
            _Row(
              icon: Icons.folder_shared_outlined,
              label: 'المستندات',
              onTap: () => context.push(Routes.documents),
            ),
            _Row(
              icon: Icons.bar_chart_outlined,
              label: 'الإحصاءات',
              onTap: () => context.push(Routes.stats),
            ),
            if (mailOn)
              _Row(
                icon: Icons.local_post_office_outlined,
                label: 'توصيل البريد',
                onTap: () => context.push(Routes.mail),
              ),
            _Row(
              icon: Icons.notifications_none,
              label: 'الإشعارات',
              onTap: () => context.push(Routes.notifications),
            ),
            _Row(
              icon: Icons.tune,
              label: 'إعدادات الإشعارات',
              onTap: () => context.push(Routes.notificationSettings),
            ),
            _Row(
              icon: Icons.support_agent_outlined,
              label: 'الدعم',
              onTap: () => context.push(Routes.support),
            ),
            const ThemeModeTile(),
            const Divider(),
            _Row(
              icon: Icons.gavel_outlined,
              label: 'الشروط والأحكام',
              onTap: () => context.push(Routes.legal(LegalSlugs.terms)),
            ),
            _Row(
              icon: Icons.privacy_tip_outlined,
              label: 'سياسة الخصوصية',
              onTap: () => context.push(Routes.legal(LegalSlugs.privacy)),
            ),
            const Divider(),
            _Row(
              icon: Icons.logout,
              label: GarajiStrings.logout,
              onTap: () => _confirmLogout(context, ref),
            ),
            _Row(
              icon: Icons.delete_forever_outlined,
              label: 'حذف الحساب',
              danger: true,
              onTap: () => context.push(Routes.profileDelete),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final actions = ref.read(sessionActionsProvider);
    final block = actions.leaveBlockReason;
    if (block != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(block)));
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(GarajiStrings.logout),
        content: const Text(
          'هل تريد تسجيل الخروج؟ ستنقطع عن الاتصال وتتوقّف الطلبات حتى تعود.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('تراجع'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(GarajiStrings.logout),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final outcome = await actions.logout();
    if (outcome is LogoutRefused && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(outcome.messageAr)));
    }
  }
}

class LegalSlugs {
  const LegalSlugs._();

  static const String terms = 'terms_conditions';
  static const String privacy = 'privacy_policy';

  static String titleFor(String slug) => switch (slug) {
        terms => 'الشروط والأحكام',
        privacy => 'سياسة الخصوصية',
        'about_us' => 'من نحن',
        'how_to_use' => 'كيف تستخدم التطبيق',
        'join_us' => 'كيف تنضمّ إلينا',
        _ => 'گراجي',
      };
}

class _Header extends StatelessWidget {
  const _Header({required this.captain});

  final Captain captain;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GarajiSpacing.lg),
      child: Row(
        children: [
          AvatarImage(url: captain.profileImage, name: captain.name, size: 64),
          const SizedBox(width: GarajiSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  captain.name.isEmpty ? 'كابتن' : captain.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  PhoneFormat.pretty(captain.phone),
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.right,
                  style: GarajiText.body2.copyWith(color: context.appMuted),
                ),
                const SizedBox(height: GarajiSpacing.xs),
                Row(
                  children: [
                    StarRating(value: captain.rating, size: 16),
                    const SizedBox(width: GarajiSpacing.xs),
                    Text(
                      captain.rating.toStringAsFixed(1),
                      style: GarajiText.caption,
                    ),
                    const SizedBox(width: GarajiSpacing.md),
                    Text(
                      ProfilePolicy.tripsLabel(captain.totalTrips),
                      style: GarajiText.caption.copyWith(color: context.appMuted),
                    ),
                  ],
                ),
                if (!captain.status.isApproved || captain.isSuspended) ...[
                  const SizedBox(height: GarajiSpacing.xs),
                  StatusChip(
                    label: captain.isSuspended
                        ? 'موقوف'
                        : StatusLabels.account(captain.status),
                    color: captain.isSuspended
                        ? context.palette.error
                        : StatusLabels.accountColor(captain.status, context.palette),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final color = danger ? context.palette.error : null;
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(label, style: TextStyle(color: color)),
      trailing: danger ? null : const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
