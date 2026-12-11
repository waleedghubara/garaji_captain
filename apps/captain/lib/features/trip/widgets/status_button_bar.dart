import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../trip_actions.dart';

class StatusButtonBar extends StatelessWidget {
  const StatusButtonBar({
    required this.bar,
    required this.busy,
    required this.onAction,
    this.outlined = false,
    this.padding = const EdgeInsets.all(GarajiSpacing.lg),
    super.key,
  });

  final TripActionBar bar;

  final bool busy;

  final Future<void> Function(TripAction action) onAction;

  final bool outlined;

  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    if (bar.isEmpty) {
      final note = bar.note;
      return note == null
          ? const SizedBox.shrink()
          : Padding(
              padding: padding,
              child: Text(
                note,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            );
    }

    final secondary = bar.secondary;
    final primary = bar.primary;

    return Padding(
      padding: padding,
      child: Row(
        spacing: GarajiSpacing.sm,
        children: [
          if (secondary != null)
            Expanded(
              child: SecondaryButton(
                label: secondary.label,
                onPressed: busy ? null : () => _run(context, secondary),
              ),
            ),
          if (primary != null)
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 56,
                child: outlined
                    ? SecondaryButton(
                        label: primary.label,
                        icon: _iconFor(primary),
                        onPressed: busy ? null : () => _run(context, primary),
                      )
                    : PrimaryButton(
                        label: primary.label,
                        icon: _iconFor(primary),
                        loading: busy,
                        onPressed: busy ? null : () => _run(context, primary),
                      ),
              ),
            ),
        ],
      ),
    );
  }

  static IconData? _iconFor(TripAction action) => switch (action.kind) {
        TripActionKind.tripDepart => Icons.rocket_launch_rounded,
        TripActionKind.tripStart => Icons.play_arrow_rounded,
        TripActionKind.tripComplete => Icons.flag_rounded,
        TripActionKind.finish => Icons.check_circle_rounded,
        TripActionKind.rideStatus => switch (action.wireStatus) {
            'heading_to' => Icons.navigation_rounded,
            'arrived' => Icons.place_rounded,
            'onboard' => Icons.person_add_alt_1_rounded,
            'dropped' => Icons.where_to_vote_rounded,
            _ => null,
          },
      };

  Future<void> _run(BuildContext context, TripAction action) async {
    if (action.needsConfirm) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(action.confirmTitle!),
          content: Text(action.confirmBody ?? ''),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('تراجع'),
            ),
            FilledButton(
              style: action.danger
                  ? FilledButton.styleFrom(
                      backgroundColor: context.palette.error,
                    )
                  : null,
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(action.label),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
    }

    await onAction(action);
  }
}
