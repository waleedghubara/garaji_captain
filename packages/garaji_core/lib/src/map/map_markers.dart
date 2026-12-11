import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../theme/garaji_colors.dart';

const AssetImage captainCarImage = AssetImage('assets/images/car_top.png', package: 'garaji_core');

class CaptainCarMarker extends StatelessWidget {
  const CaptainCarMarker({
    super.key,
    this.headingDeg = 0,
    this.size = 48,
    this.stale = false,
  });

  final double headingDeg;

  final double size;

  final bool stale;

  static const ColorFilter _greyscale = ColorFilter.matrix(<double>[
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0, 0, 0, 1, 0,
  ]);

  @override
  Widget build(BuildContext context) {
    const car = Image(image: captainCarImage, fit: BoxFit.contain, filterQuality: FilterQuality.medium);
    final Widget drawn = Stack(
      alignment: Alignment.center,
      children: [
        Transform.translate(
          offset: Offset(size * 0.03, size * 0.05),
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: size * 0.05, sigmaY: size * 0.05),
            child: const ColorFiltered(
              colorFilter: ColorFilter.mode(Color(0x8A000000), BlendMode.srcIn),
              child: car,
            ),
          ),
        ),
        car,
      ],
    );
    return Transform.rotate(
      angle: headingDeg * math.pi / 180,
      child: SizedBox(
        width: size,
        height: size,
        child: stale
            ? Opacity(opacity: 0.5, child: ColorFiltered(colorFilter: _greyscale, child: drawn))
            : drawn,
      ),
    );
  }

  static Marker at(
    LatLng point, {
    double headingDeg = 0,
    double size = 48,
    bool stale = false,
  }) =>
      Marker(
        point: point,
        width: size,
        height: size,
        alignment: Alignment.center,
        child: CaptainCarMarker(headingDeg: headingDeg, size: size, stale: stale),
      );
}

class PinMarker extends StatelessWidget {
  const PinMarker({
    super.key,
    required this.color,
    this.icon = Icons.place,
    this.size = 40,
  });

  final Color color;
  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) => Icon(
        icon,
        color: color,
        size: size,
        shadows: const [
          Shadow(color: Colors.black38, blurRadius: 4, offset: Offset(0, 2)),
        ],
      );

  static Marker pickup(LatLng point) => _pin(point, GarajiColors.success);

  static Marker dropoff(LatLng point) => _pin(point, GarajiColors.error);

  static Marker _pin(LatLng point, Color color, {double size = 40}) => Marker(
        point: point,
        width: size,
        height: size,
        alignment: Alignment.topCenter,
        child: PinMarker(color: color, size: size),
      );
}
