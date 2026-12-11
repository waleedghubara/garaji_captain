import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../stats_policy.dart';

class EarningsChart extends StatelessWidget {
  const EarningsChart({
    required this.points,
    required this.period,
    this.height = 140,
    super.key,
  });

  final List<StatsPoint> points;
  final StatsPeriod period;
  final double height;

  @override
  Widget build(BuildContext context) {
    final max = StatsPolicy.maxEarnings(points);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('الأرباح', style: Theme.of(context).textTheme.titleMedium),
            Text(
              max == 0 ? 'لا أرباح في هذه الفترة' : 'الأعلى ${Money.compact(max)}',
              style: GarajiText.caption.copyWith(color: context.appMuted),
            ),
          ],
        ),
        const SizedBox(height: GarajiSpacing.md),
        SizedBox(
          height: height,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < points.length; i++) ...[
                Expanded(
                  child: EarningsBar(
                    point: points[i],
                    fraction: max == 0 ? 0 : points[i].earnings / max,
                    label: StatsPolicy.barLabel(
                      points[i],
                      period,
                      index: i,
                      count: points.length,
                    ),
                    dense: points.length > 10,
                  ),
                ),
                if (i < points.length - 1)
                  SizedBox(width: points.length > 10 ? 2 : GarajiSpacing.xs),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class EarningsBar extends StatelessWidget {
  const EarningsBar({
    required this.point,
    required this.fraction,
    required this.label,
    this.dense = false,
    super.key,
  });

  final StatsPoint point;

  final double fraction;
  final String label;

  final bool dense;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final empty = point.earnings <= 0;
    return Semantics(
      label: '${point.date}: ${Money.iqd(point.earnings)}',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (!dense && !empty)
            Text(
              Money.compact(point.earnings),
              style: GarajiText.caption.copyWith(fontSize: 10),
              maxLines: 1,
              overflow: TextOverflow.clip,
            ),
          Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: FractionallySizedBox(
                heightFactor: empty ? 0.03 : fraction.clamp(0.04, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: empty ? context.appBorder : primary,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: GarajiSpacing.xs),
          Text(
            label,
            style: GarajiText.caption.copyWith(color: context.appMuted, fontSize: 10),
            maxLines: 1,
          ),
        ],
      ),
    );
  }
}
