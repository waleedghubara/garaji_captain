import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';
import 'package:go_router/go_router.dart';

import '../features/presence/presence_lifecycle.dart';

class HomeShell extends ConsumerWidget {
  const HomeShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const List<({String label, IconData icon})> _tabs = [
    (label: 'الرئيسية', icon: Icons.home_outlined),
    (label: 'المواعيد', icon: Icons.event_outlined),
    (label: 'المحفظة', icon: Icons.account_balance_wallet_outlined),
    (label: 'المزيد', icon: Icons.menu),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PresenceLifecycle(
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(GarajiRadii.lg),
          ),
          child: NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) => navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            ),
            destinations: [
              for (final tab in _tabs)
                NavigationDestination(icon: Icon(tab.icon), label: tab.label),
            ],
          ),
        ),
      ),
    );
  }
}
