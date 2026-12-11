import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

class TripLayout extends StatelessWidget {
  const TripLayout({
    required this.map,
    required this.top,
    required this.bottom,
    super.key,
  });

  final Widget map;
  final List<Widget> top;
  final List<Widget> bottom;

  static const double _topShare = 0.36;
  static const double _bottomShare = 0.62;

  @override
  Widget build(BuildContext context) {
    final scrim = context.appBg;
    final topInset = MediaQuery.paddingOf(context).top;

    return Stack(
      children: [
        Positioned.fill(child: map),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: topInset + GarajiSpacing.xl,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [scrim.withValues(alpha: 0.92), scrim.withValues(alpha: 0)],
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => Column(
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: constraints.maxHeight * _topShare),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        GarajiSpacing.lg,
                        GarajiSpacing.sm,
                        GarajiSpacing.lg,
                        0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: _spaced(top),
                      ),
                    ),
                  ),
                  const Spacer(),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: constraints.maxHeight * _bottomShare),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        GarajiSpacing.lg,
                        0,
                        GarajiSpacing.lg,
                        GarajiSpacing.md,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: _spaced(bottom),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  static List<Widget> _spaced(List<Widget> children) => [
        for (var index = 0; index < children.length; index++) ...[
          if (index > 0) const SizedBox(height: GarajiSpacing.sm),
          children[index],
        ],
      ];
}

class FloatingCard extends StatelessWidget {
  const FloatingCard({
    required this.child,
    this.padding = const EdgeInsets.all(GarajiSpacing.lg),
    this.onTap,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  static const BorderRadius radius = BorderRadius.all(Radius.circular(GarajiRadii.lg));

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: context.appBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: context.isDark ? 0.35 : 0.12),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: colors.surface.withValues(alpha: 0.96),
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
