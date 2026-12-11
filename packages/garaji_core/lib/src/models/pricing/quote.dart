import 'package:freezed_annotation/freezed_annotation.dart';

import '../common/converters.dart';
import '../common/refs.dart';

part 'quote.freezed.dart';
part 'quote.g.dart';

@freezed
abstract class RideOptions with _$RideOptions {
  const factory RideOptions({
    @BoolFromJson() @Default(false) bool roundTrip,
    @IntFromJson() @Default(0) int cityHours,
    @IntFromJson() @Default(0) int waitingHours,
  }) = _RideOptions;

  factory RideOptions.fromJson(Map<String, dynamic> json) =>
      _$RideOptionsFromJson(json);

  const RideOptions._();

  bool get isEmpty => !roundTrip && cityHours == 0 && waitingHours == 0;
  bool get isNotEmpty => !isEmpty;
}

@freezed
abstract class QuoteClass with _$QuoteClass {
  const factory QuoteClass({
    @IntFromJson() required int vehicleTypeId,
    required String nameAr,
    @IntFromJson() @Default(4) int seatsCount,
    String? icon,
    String? imageUrl,
    @IntFromJson() required int basePrice,
    @IntFromJson() required int seatPrice,

    @IntFromJson() @Default(0) int frontSeatPrice,

    @BoolFromJson() @Default(false) bool isDefault,
    @Default(<PriceLine>[]) List<PriceLine> optionsBreakdown,
    @IntFromJson() required int total,
    @Default(<QuoteTier>[]) List<QuoteTier> tiers,
  }) = _QuoteClass;

  factory QuoteClass.fromJson(Map<String, dynamic> json) =>
      _$QuoteClassFromJson(json);

  const QuoteClass._();

  QuoteTier? tierFor(int? tierId) {
    if (tierId == null) return null;
    for (final t in tiers) {
      if (t.tierId == tierId) return t;
    }
    return null;
  }

  QuoteTier? get defaultTier {
    if (tiers.isEmpty) return null;
    for (final t in tiers) {
      if (t.isDefault) return t;
    }
    return tiers.first;
  }

  QuoteTier? tierOrDefault(int? tierId) => tierFor(tierId) ?? defaultTier;

  int priceFor(int? tierId, {required bool seat}) {
    final tier = tierOrDefault(tierId);
    return seat ? (tier?.seatPrice ?? seatPrice) : (tier?.total ?? total);
  }

  int totalFor(int? tierId) => tierOrDefault(tierId)?.total ?? total;

  int? frontSeatPriceFor(int? tierId) {
    final tier = tierOrDefault(tierId);
    final price = tier != null ? tier.frontSeatPrice : frontSeatPrice;
    return price > 0 ? price : null;
  }

  int get maxSeats => seatsCount > 1 ? seatsCount : 1;

  bool includesFrontSeat(int seats) => seats >= maxSeats;
}

@freezed
abstract class QuoteTier with _$QuoteTier {
  const factory QuoteTier({
    @IntFromJson() required int tierId,
    required String nameAr,
    String? descriptionAr,
    @IntFromJson() @Default(0) int pricePercent,
    @IntFromJson() required int basePrice,
    @IntFromJson() required int seatPrice,

    @IntFromJson() @Default(0) int frontSeatPrice,
    @IntFromJson() required int total,

    @BoolFromJson() @Default(false) bool isDefault,
  }) = _QuoteTier;

  factory QuoteTier.fromJson(Map<String, dynamic> json) =>
      _$QuoteTierFromJson(json);
}

@freezed
abstract class Quote with _$Quote {
  const factory Quote({
    required String quoteId,
    @DateTimeIsoConverter() required DateTime expiresAt,
    required GovernorateRef fromGovernorate,
    required GovernorateRef toGovernorate,
    RouteInfo? route,

    @BoolFromJson() @Default(false) bool frontSeat,
    @Default(<QuoteClass>[]) List<QuoteClass> classes,
  }) = _Quote;

  factory Quote.fromJson(Map<String, dynamic> json) => _$QuoteFromJson(json);

  const Quote._();

  QuoteClass? classFor(int? vehicleTypeId) {
    if (vehicleTypeId == null) return null;
    for (final c in classes) {
      if (c.vehicleTypeId == vehicleTypeId) return c;
    }
    return null;
  }

  QuoteClass? get cheapest {
    if (classes.isEmpty) return null;
    return classes.reduce((a, b) => a.total <= b.total ? a : b);
  }

  QuoteClass? get defaultClass {
    for (final c in classes) {
      if (c.isDefault) return c;
    }
    return cheapest;
  }

  bool get isEmpty => classes.isEmpty;
}
