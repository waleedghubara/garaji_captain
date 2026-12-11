import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../api/endpoints/geo_api.dart';
import '../l10n/strings/common.dart';
import '../location/iraq_bounds.dart';
import '../models/config/config.dart';
import '../models/geo/geo.dart';
import '../theme/garaji_colors.dart';
import '../utils/logger.dart';
import 'garaji_map.dart';

class PickedLocation {
  const PickedLocation({
    required this.point,
    this.address,
    this.governorateId,
    this.governorateName,
  });

  final LatLng point;
  final String? address;
  final int? governorateId;
  final String? governorateName;

  double get lat => point.latitude;
  double get lng => point.longitude;
}

class MapPickerScreen extends StatefulWidget {
  const MapPickerScreen({
    super.key,
    required this.config,
    required this.geoApi,
    this.title = 'اختر الموقع',
    this.confirmLabel = 'تأكيد',
    this.initialPoint,
    this.onMyLocation,
    this.onMyLocationUnavailable,
  });

  final MapConfig config;
  final GeoApi geoApi;
  final String title;
  final String confirmLabel;
  final LatLng? initialPoint;

  final Future<LatLng?> Function()? onMyLocation;

  final Future<void> Function(BuildContext context)? onMyLocationUnavailable;

  @override
  State<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  static const Duration _reverseDebounce = Duration(milliseconds: 500);
  static const Duration _searchDebounce = Duration(milliseconds: 400);

  final MapController _map = MapController();
  final TextEditingController _search = TextEditingController();

  Timer? _reverseTimer;
  Timer? _searchTimer;

  late LatLng _center = widget.initialPoint ?? IraqBounds.center;
  String? _address;
  int? _governorateId;
  String? _governorateName;
  bool _resolving = false;
  bool _offline = false;
  List<PlaceResult> _results = const [];

  @override
  void initState() {
    super.initState();
    unawaited(_resolve(_center));
  }

  @override
  void dispose() {
    _reverseTimer?.cancel();
    _searchTimer?.cancel();
    _search.dispose();
    _map.dispose();
    super.dispose();
  }

  void _onPositionChanged(MapCamera camera, bool hasGesture) {
    _center = camera.center;
    if (!hasGesture) return;

    _reverseTimer?.cancel();
    _reverseTimer = Timer(_reverseDebounce, () => _resolve(_center));

    if (_address != null || _governorateId != null) {
      setState(() {
        _address = null;
        _governorateId = null;
        _governorateName = null;
      });
    }
  }

  Future<void> _resolve(LatLng point) async {
    setState(() => _resolving = true);
    try {
      final result = await widget.geoApi.reverse(lat: point.latitude, lng: point.longitude);
      if (!mounted) return;
      setState(() {
        _address = result.address;
        _governorateId = result.governorateId;
        _governorateName = result.nameAr;
        _offline = false;
        _resolving = false;
      });
    } catch (error) {
      if (!mounted) return;
      Log.w('تعذّر تحديد العنوان: $error');
      setState(() {
        _offline = true;
        _resolving = false;
      });
    }
  }

  void _onSearchChanged(String query) {
    _searchTimer?.cancel();
    if (query.trim().length < 3) {
      setState(() => _results = const []);
      return;
    }
    _searchTimer = Timer(_searchDebounce, () => _runSearch(query.trim()));
  }

  Future<void> _runSearch(String query) async {
    try {
      final results = await widget.geoApi.search(
        query: query,
        lat: _center.latitude,
        lng: _center.longitude,
      );
      if (!mounted) return;
      setState(() => _results = results);
    } catch (error) {
      if (!mounted) return;
      setState(() => _results = const []);
    }
  }

  void _goTo(LatLng point) {
    _search.clear();
    setState(() => _results = const []);
    FocusScope.of(context).unfocus();
    _map.move(point, 16);
    _center = point;
    _reverseTimer?.cancel();
    unawaited(_resolve(point));
  }

  Future<void> _myLocation() async {
    final point = await widget.onMyLocation?.call();
    if (!mounted) return;
    if (point == null) {
      if (widget.onMyLocationUnavailable != null) {
        await widget.onMyLocationUnavailable!(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(GarajiStrings.locationDenied)),
        );
      }
      return;
    }
    _goTo(point);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Stack(
        children: [
          GarajiMap(
            config: widget.config,
            controller: _map,
            initialCenter: _center,
            initialZoom: 15,
            onPositionChanged: _onPositionChanged,
          ),

          IgnorePointer(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: Icon(
                  Icons.place,
                  size: 44,
                  color: GarajiColors.gold,
                  shadows: const [
                    Shadow(color: Colors.black45, blurRadius: 6),
                  ],
                ),
              ),
            ),
          ),

          _SearchBar(
            controller: _search,
            onChanged: _onSearchChanged,
            results: _results,
            onPick: (place) => _goTo(LatLng(place.lat, place.lng)),
          ),

          if (widget.onMyLocation != null)
            Positioned(
              right: 16,
              bottom: 172,
              child: FloatingActionButton.small(
                heroTag: 'picker_my_location',
                onPressed: _myLocation,
                child: const Icon(Icons.my_location),
              ),
            ),

          _Sheet(
            address: _address,
            governorateName: _governorateName,
            governorateId: _governorateId,
            resolving: _resolving,
            offline: _offline,
            confirmLabel: widget.confirmLabel,
            onConfirm: () => Navigator.of(context).pop(
              PickedLocation(
                point: _center,
                address: _address,
                governorateId: _governorateId,
                governorateName: _governorateName,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.onChanged,
    required this.results,
    required this.onPick,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final List<PlaceResult> results;
  final ValueChanged<PlaceResult> onPick;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 12,
      left: 12,
      right: 12,
      child: Column(
        children: [
          Material(
            elevation: 3,
            borderRadius: BorderRadius.circular(12),
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(
                hintText: 'ابحث عن مكان…',
                prefixIcon: Icon(Icons.search),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
          ),
          if (results.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Material(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                clipBehavior: Clip.antiAlias,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 240),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final place = results[index];
                      return ListTile(
                        dense: true,
                        leading: const Icon(Icons.place_outlined),
                        title: Text(place.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: place.address.isEmpty
                            ? null
                            : Text(
                                place.address,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                        onTap: () => onPick(place),
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Sheet extends StatelessWidget {
  const _Sheet({
    required this.address,
    required this.governorateName,
    required this.governorateId,
    required this.resolving,
    required this.offline,
    required this.confirmLabel,
    required this.onConfirm,
  });

  final String? address;
  final String? governorateName;
  final int? governorateId;
  final bool resolving;
  final bool offline;
  final String confirmLabel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final outsideServiceArea = !resolving && !offline && governorateId == null;
    final canConfirm = !resolving && !outsideServiceArea;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 12)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    resolving
                        ? 'جارِ تحديد العنوان…'
                        : (address ?? 'نقطة على الخريطة'),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(width: 8),
                _GovernorateBadge(
                  name: governorateName,
                  known: governorateId != null,
                  offline: offline,
                ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: canConfirm ? onConfirm : null,
              child: Text(confirmLabel),
            ),
          ],
        ),
      ),
    );
  }
}

class _GovernorateBadge extends StatelessWidget {
  const _GovernorateBadge({
    required this.name,
    required this.known,
    required this.offline,
  });

  final String? name;
  final bool known;
  final bool offline;

  @override
  Widget build(BuildContext context) {
    final color = known ? GarajiColors.success : GarajiColors.error;
    final label = known
        ? (name ?? 'محافظة')
        : (offline ? 'بلا اتصال' : 'خارج منطقة الخدمة');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
