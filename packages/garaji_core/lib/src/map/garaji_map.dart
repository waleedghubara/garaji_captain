import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_cancellable_tile_provider/flutter_map_cancellable_tile_provider.dart';
import 'package:latlong2/latlong.dart';

import '../location/iraq_bounds.dart';
import '../models/config/config.dart';

class GarajiMap extends StatelessWidget {
  const GarajiMap({
    super.key,
    required this.config,
    this.controller,
    this.initialCenter,
    this.initialZoom = 13,
    this.markers = const [],
    this.polylines = const [],
    this.onTap,
    this.onPositionChanged,
    this.interactive = true,
    this.children = const [],
    this.tileProvider,
    this.fitPoints,
    this.fitPadding = const EdgeInsets.all(40),
  });

  final MapConfig config;
  final MapController? controller;
  final LatLng? initialCenter;
  final double initialZoom;
  final List<Marker> markers;
  final List<Polyline> polylines;
  final void Function(LatLng point)? onTap;
  final void Function(MapCamera camera, bool hasGesture)? onPositionChanged;
  final bool interactive;

  final List<Widget> children;

  final List<LatLng>? fitPoints;

  final EdgeInsets fitPadding;

  final TileProvider? tileProvider;

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: controller,
      options: MapOptions(
        initialCenter: initialCenter ?? IraqBounds.center,
        initialZoom: initialZoom,
        initialCameraFit: (fitPoints?.length ?? 0) >= 2
            ? CameraFit.coordinates(coordinates: fitPoints!, padding: fitPadding)
            : null,
        minZoom: config.minZoom.toDouble(),
        maxZoom: config.maxZoom.toDouble(),
        cameraConstraint: IraqBounds.cameraConstraint,
        onTap: onTap == null ? null : (_, point) => onTap!(point),
        onPositionChanged: onPositionChanged == null
            ? null
            : (camera, hasGesture) => onPositionChanged!(camera, hasGesture),
        interactionOptions: InteractionOptions(
          flags: interactive
              ? InteractiveFlag.all & ~InteractiveFlag.rotate
              : InteractiveFlag.none,
        ),
      ),
      children: [
        TileLayer(
          urlTemplate: config.tileUrl,
          tileProvider: tileProvider ?? CancellableNetworkTileProvider(),
          maxNativeZoom: config.maxZoom,
          userAgentPackageName: 'site.garaj_baghdad.app',
        ),
        if (polylines.isNotEmpty) PolylineLayer(polylines: polylines),
        if (markers.isNotEmpty) MarkerLayer(markers: markers),
        ...children,
        _Attribution(text: config.attribution),
      ],
    );
  }
}

class _Attribution extends StatelessWidget {
  const _Attribution({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.bottomLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          color: Colors.white70,
          child: Text(
            text,
            style: const TextStyle(fontSize: 9, color: Colors.black87),
            textDirection: TextDirection.ltr,
          ),
        ),
      );
}
