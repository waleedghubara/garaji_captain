import 'dart:async';

import 'package:flutter/material.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../../shared/external_maps.dart';

class NavigateButton extends StatelessWidget {
  const NavigateButton({
    required this.target,
    required this.label,
    this.roadPoint,
    this.filled = false,
    super.key,
  });

  final RidePoint target;
  final String label;

  final RidePoint? roadPoint;

  final bool filled;

  @override
  Widget build(BuildContext context) {
    Future<void> open() async {
      final road = roadPoint;
      final opened = await ExternalMaps.open(
        lat: target.lat,
        lng: target.lng,
        road: road == null ? null : (lat: road.lat, lng: road.lng),
      );
      if (opened || !context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا يوجد تطبيق خرائط على الجهاز')),
      );
    }

    if (filled) {
      return SizedBox(
        height: 56,
        child: PrimaryButton(label: label, icon: Icons.navigation_outlined, onPressed: open),
      );
    }
    return SecondaryButton(
      label: label,
      icon: Icons.navigation_outlined,
      onPressed: () => unawaited(open()),
    );
  }
}
