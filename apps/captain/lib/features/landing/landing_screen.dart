import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart' hide Banner;
import 'package:garaji_core/garaji_core.dart' as core show Banner;
import 'package:go_router/go_router.dart';

import '../../app/brand.dart';
import '../../app/router.dart';
import '../../shared/phone_actions.dart';
import '../support/support_provider.dart';

class LandingScreen extends ConsumerWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(GarajiSpacing.lg),
          children: const [
            SizedBox(height: GarajiSpacing.xl),
            _Header(),
            SizedBox(height: GarajiSpacing.xl),
            _Banners(),
            SizedBox(height: GarajiSpacing.lg),
            _WhyJoinCards(),
            SizedBox(height: GarajiSpacing.lg),
            _ContactCard(),
          ],
        ),
      ),
      bottomNavigationBar: const _Actions(),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const GarajiBrandMark(
          image: AssetImage(CaptainBrand.logo),
          semanticLabel: GarajiStrings.appNameCaptain,
          size: 128,
        ),
        const SizedBox(height: GarajiSpacing.md),
        Text(
          'اشتغل وقتما تريد',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            label: 'انضم ككابتن',
            onPressed: () async => context.push(Routes.register),
          ),
          const SizedBox(height: GarajiSpacing.sm),
          SecondaryButton(
            label: GarajiStrings.login,
            onPressed: () async => context.push(Routes.login),
          ),
        ],
      ),
    );
  }
}

class _Banners extends ConsumerWidget {
  const _Banners();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banners = ref.watch(_bannersProvider);

    return banners.maybeWhen(
      data: (items) => items.isEmpty
          ? const SizedBox.shrink()
          : SizedBox(
              height: 140,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: items.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(width: GarajiSpacing.sm),
                itemBuilder: (context, index) => ClipRRect(
                  borderRadius: GarajiRadii.cardRadius,
                  child: Image.network(
                    items[index].imageUrl,
                    width: 300,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ),
            ),
      orElse: () => const SizedBox.shrink(),
    );
  }
}

class _WhyJoinCards extends StatelessWidget {
  const _WhyJoinCards();

  static const List<({IconData icon, String title, String body})> _cards = [
    (
      icon: Icons.schedule,
      title: 'دوام مرن',
      body: 'اتّصل متى شئت واقطع الرحلات التي تناسبك.',
    ),
    (
      icon: Icons.payments_outlined,
      title: 'أرباح واضحة',
      body: 'تعرف أجرتك وعمولتها قبل أن تقبل الرحلة.',
    ),
    (
      icon: Icons.route_outlined,
      title: 'سيارة كاملة أو مقاعد',
      body: 'اختر أن تنقل راكباً واحداً أو تملأ سيارتك بين المحافظات.',
    ),
    (
      icon: Icons.account_balance_wallet_outlined,
      title: 'محفظة ومحاسبة',
      body: 'رصيدك وحركاتك أمامك، والسحب بطلب من التطبيق.',
    ),
    (
      icon: Icons.support_agent_outlined,
      title: 'دعم قريب',
      body: 'فريق يجيبك حين تحتاج.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final card in _cards)
          Card(
            margin: const EdgeInsets.only(bottom: GarajiSpacing.sm),
            child: ListTile(
              leading: Icon(card.icon),
              title: Text(card.title),
              subtitle: Text(card.body),
            ),
          ),
      ],
    );
  }
}

class _ContactCard extends ConsumerWidget {
  const _ContactCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(supportSettingsProvider);

    return settings.maybeWhen(
      data: (value) {
        final phone = value.supportPhone;
        if (phone == null || phone.isEmpty) return const SizedBox.shrink();
        return Card(
          child: ListTile(
            leading: const Icon(Icons.call_outlined),
            title: const Text('تواصل معنا'),
            subtitle: Text(phone, textDirection: TextDirection.ltr),
            onTap: () => PhoneActions.call(phone),
          ),
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}

final _bannersProvider = FutureProvider<List<core.Banner>>((ref) async {
  return ref.read(contentApiProvider).banners(audience: 'captain');
});
