import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../../app/theme_mode_provider.dart';

class ThemeModeCopy {
  const ThemeModeCopy._();

  static const String title = 'المظهر';
  static const String system = 'تلقائي';
  static const String light = 'فاتح';
  static const String dark = 'داكن';
}

class ThemeModeTile extends ConsumerWidget {
  const ThemeModeTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const ListTile(
          leading: Icon(Icons.dark_mode_outlined),
          title: Text(ThemeModeCopy.title),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(GarajiSpacing.lg, 0, GarajiSpacing.lg, GarajiSpacing.sm),
          child: SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(value: ThemeMode.system, label: Text(ThemeModeCopy.system)),
              ButtonSegment(value: ThemeMode.light, label: Text(ThemeModeCopy.light), icon: Icon(Icons.light_mode_outlined)),
              ButtonSegment(value: ThemeMode.dark, label: Text(ThemeModeCopy.dark), icon: Icon(Icons.dark_mode_outlined)),
            ],
            selected: {mode},
            showSelectedIcon: false,
            style: const ButtonStyle(visualDensity: VisualDensity.compact),
            onSelectionChanged: (selection) => unawaited(ref.read(themeModeProvider.notifier).set(selection.first)),
          ),
        ),
      ],
    );
  }
}
