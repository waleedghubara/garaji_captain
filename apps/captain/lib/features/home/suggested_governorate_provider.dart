import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garaji_core/garaji_core.dart';

import '../../shared/location_providers.dart';
import 'captain_status_provider.dart';

final suggestedGovernorateProvider = FutureProvider<int?>((ref) async {
  final device = await ref.read(lastKnownPointProvider)();
  final status = ref.read(captainStatusProvider).value;
  final lat = device?.lat ?? status?.lat;
  final lng = device?.lng ?? status?.lng;
  if (lat == null || lng == null) return null;

  try {
    final resolved = await ref.read(geoApiProvider).resolve(lat: lat, lng: lng);
    return resolved.governorateId;
  } catch (_) {
    return null;
  }
});
