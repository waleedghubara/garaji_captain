import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import 'stats_policy.dart';
import 'stats_provider.dart';
import 'widgets/earnings_chart.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  StatsPeriod _period = StatsPeriod.week;

  @override
  Widget build(BuildContext context) {
    final snapshot = ref.watch(statsProvider(_period));
    final mailOn = ref.watch(appConfigProvider).features.mail;

    return Scaffold(
      appBar: AppBar(title: const Text('الإحصاءات')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              GarajiSpacing.lg,
              GarajiSpacing.md,
              GarajiSpacing.lg,
              GarajiSpacing.sm,
            ),
            child: SegmentedButton<StatsPeriod>(
              segments: [
                for (final period in StatsPeriod.values)
                  ButtonSegment(value: period, label: Text(period.labelAr)),
              ],
              selected: {_period},
              showSelectedIcon: false,
              onSelectionChanged: (selection) =>
                  setState(() => _period = selection.first),
            ),
          ),
          Expanded(
            child: snapshot.when(
              loading: () => const SkeletonList(itemCount: 3, itemHeight: 120),
              error: (error, _) => ErrorView(
                error: error,
                onRetry: () async => ref.invalidate(statsProvider(_period)),
              ),
              data: (value) => _Body(
                snapshot: value,
                period: _period,
                mailOn: mailOn,
                onRefresh: () async {
                  final error =
                      await ref.read(statsProvider(_period).notifier).refresh();
                  if (error != null && context.mounted) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(error)));
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.snapshot,
    required this.period,
    required this.mailOn,
    required this.onRefresh,
  });

  final StatsSnapshot snapshot;
  final StatsPeriod period;
  final bool mailOn;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final stats = snapshot.stats;
    final points = StatsPolicy.denseSeries(stats, period);
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          GarajiSpacing.lg,
          GarajiSpacing.sm,
          GarajiSpacing.lg,
          GarajiSpacing.xl,
        ),
        children: [
          if (snapshot.fromCache) ...[
            _OfflineNotice(fetchedAt: snapshot.fetchedAt),
            const SizedBox(height: GarajiSpacing.md),
          ],
          _HeroCard(stats: stats, period: period),
          const SizedBox(height: GarajiSpacing.md),
          _CardsGrid(
            cards: [
              _StatCard(
                title: 'الرحلات',
                value: '${stats.tripsTotal}',
                icon: Icons.route_outlined,
              ),
              _StatCard(
                title: 'المكتملة',
                value: '${stats.tripsCompleted}',
                icon: Icons.check_circle_outline,
                color: context.palette.success,
              ),
              _StatCard(
                title: 'الملغاة',
                value: '${stats.tripsCancelled}',
                icon: Icons.cancel_outlined,
                color: stats.tripsCancelled > 0 ? context.palette.error : null,
              ),
              _StatCard(
                title: 'العمولة',
                value: Money.iqd(stats.commissionTotal),
                icon: Icons.percent,
                color: context.palette.warning,
              ),
              if (StatsPolicy.showMail(stats, featureOn: mailOn))
                _StatCard(
                  title: 'توصيلات البريد',
                  value: '${stats.mailTotal}',
                  subtitle: Money.iqd(stats.mailEarnings),
                  icon: Icons.local_post_office_outlined,
                  color: context.palette.info,
                ),
            ],
          ),
          const SizedBox(height: GarajiSpacing.md),
          _Card(child: _CompletionRow(stats: stats)),
          const SizedBox(height: GarajiSpacing.md),
          _Card(child: EarningsChart(points: points, period: period)),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.stats, required this.period});

  final CaptainStats stats;
  final StatsPeriod period;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: GarajiRadii.cardRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الأرباح الصافية — ${period.labelAr}',
            style: GarajiText.caption.copyWith(color: scheme.onPrimary),
          ),
          const SizedBox(height: GarajiSpacing.xs),
          Text(
            Money.iqd(stats.earningsNet),
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(color: scheme.onPrimary, fontWeight: FontWeight.w800),
          ),
          if (stats.mailEarnings > 0) ...[
            const SizedBox(height: GarajiSpacing.xs),
            Text(
              'مع البريد: ${Money.iqd(StatsPolicy.totalIncome(stats))}',
              style: GarajiText.caption.copyWith(color: scheme.onPrimary),
            ),
          ],
        ],
      ),
    );
  }
}

class _CardsGrid extends StatelessWidget {
  const _CardsGrid({required this.cards});

  final List<Widget> cards;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - GarajiSpacing.md) / 2;
        return Wrap(
          spacing: GarajiSpacing.md,
          runSpacing: GarajiSpacing.md,
          children: [
            for (final card in cards) SizedBox(width: width, child: card),
          ],
        );
      },
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.lg),
      decoration: BoxDecoration(
        color: context.appSurface,
        borderRadius: GarajiRadii.cardRadius,
        border: Border.all(color: context.appBorder),
      ),
      child: child,
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    this.subtitle,
    this.color,
  });

  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color ?? context.appMuted),
          const SizedBox(height: GarajiSpacing.sm),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: color ?? context.appText,
                ),
          ),
          if (subtitle != null)
            Text(subtitle!, style: GarajiText.caption.copyWith(color: context.appMuted)),
          Text(title, style: GarajiText.caption.copyWith(color: context.appMuted)),
        ],
      ),
    );
  }
}

class _CompletionRow extends StatelessWidget {
  const _CompletionRow({required this.stats});

  final CaptainStats stats;

  @override
  Widget build(BuildContext context) {
    final percent = StatsPolicy.completionPercent(stats);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('نسبة الإكمال', style: Theme.of(context).textTheme.titleMedium),
            Text(
              '$percent%',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: GarajiSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: percent / 100,
            minHeight: 8,
            backgroundColor: context.appSurfaceAlt,
            color: percent >= 90 ? context.palette.success : context.palette.warning,
          ),
        ),
        const SizedBox(height: GarajiSpacing.xs),
        Text(
          stats.tripsTotal == 0
              ? 'لا رحلات في هذه الفترة'
              : '${stats.tripsCompleted} من ${stats.tripsTotal} رحلة',
          style: GarajiText.caption.copyWith(color: context.appMuted),
        ),
      ],
    );
  }
}

class _OfflineNotice extends StatelessWidget {
  const _OfflineNotice({required this.fetchedAt});

  final DateTime fetchedAt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(GarajiSpacing.md),
      decoration: BoxDecoration(
        color: context.palette.warning.withValues(alpha: 0.12),
        borderRadius: GarajiRadii.cardRadius,
      ),
      child: Row(
        children: [
          Icon(Icons.cloud_off_outlined, color: context.palette.warning, size: 20),
          const SizedBox(width: GarajiSpacing.sm),
          Expanded(
            child: Text(
              'بلا اتصال — ${StatsPolicy.staleLabel(fetchedAt, DateTime.now())}',
              style: GarajiText.body2,
            ),
          ),
        ],
      ),
    );
  }
}
