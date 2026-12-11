import '../../l10n/formats/dates.dart';
import '../../models/pricing/quote.dart';
import '../api_client.dart';
import '_parsers.dart';

class PricingApi {
  const PricingApi(this._client);

  final ApiClient _client;

  Future<Quote> quote({
    required double pickupLat,
    required double pickupLng,
    required double dropoffLat,
    required double dropoffLng,
    required String mode,
    int seats = 1,
    bool frontSeat = false,
    RideOptions? options,
    DateTime? scheduledAt,
  }) async {
    final res = await _client.post<Map<String, dynamic>>(
      '/pricing/quote',
      body: {
        'pickup': {'lat': pickupLat, 'lng': pickupLng},
        'dropoff': {'lat': dropoffLat, 'lng': dropoffLng},
        'mode': mode,
        'seats': seats,
        if (frontSeat && mode == 'seat') 'front_seat': true,
        if (options != null && mode != 'seat') 'options': options.toJson(),
        if (scheduledAt != null)
          'scheduled_at': GarajiDates.toIsoBaghdad(scheduledAt),
      },
      parse: asMap,
    );
    return Quote.fromJson(res.data);
  }
}
