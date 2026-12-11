// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quote.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$RideOptions {
@BoolFromJson() bool get roundTrip;@IntFromJson() int get cityHours;@IntFromJson() int get waitingHours;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RideOptionsCopyWith<RideOptions> get copyWith => _$RideOptionsCopyWithImpl<RideOptions>(this as RideOptions, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as RideOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RideOptions&&(identical(other.roundTrip, _this.roundTrip) || other.roundTrip == _this.roundTrip)&&(identical(other.cityHours, _this.cityHours) || other.cityHours == _this.cityHours)&&(identical(other.waitingHours, _this.waitingHours) || other.waitingHours == _this.waitingHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RideOptions;
  return Object.hash(runtimeType,_this.roundTrip,_this.cityHours,_this.waitingHours);
}

@override
String toString() {
  final _this = this as RideOptions;
  return 'RideOptions(roundTrip: ${_this.roundTrip}, cityHours: ${_this.cityHours}, waitingHours: ${_this.waitingHours})';
}
}

abstract mixin class $RideOptionsCopyWith<$Res>  {
  factory $RideOptionsCopyWith(RideOptions value, $Res Function(RideOptions) _then) = _$RideOptionsCopyWithImpl;
@useResult
$Res call({
@BoolFromJson() bool roundTrip,@IntFromJson() int cityHours,@IntFromJson() int waitingHours
});
}
class _$RideOptionsCopyWithImpl<$Res>
    implements $RideOptionsCopyWith<$Res> {
  _$RideOptionsCopyWithImpl(this._self, this._then);

  final RideOptions _self;
  final $Res Function(RideOptions) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? roundTrip = null,Object? cityHours = null,Object? waitingHours = null,}) {
  return _then(RideOptions(
roundTrip: null == roundTrip ? _self.roundTrip : roundTrip // ignore: cast_nullable_to_non_nullable
as bool,cityHours: null == cityHours ? _self.cityHours : cityHours // ignore: cast_nullable_to_non_nullable
as int,waitingHours: null == waitingHours ? _self.waitingHours : waitingHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

extension RideOptionsPatterns on RideOptions {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RideOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RideOptions() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RideOptions value)  $default,){
final _that = this;
switch (_that) {
case _RideOptions():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RideOptions value)?  $default,){
final _that = this;
switch (_that) {
case _RideOptions() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@BoolFromJson()  bool roundTrip, @IntFromJson()  int cityHours, @IntFromJson()  int waitingHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RideOptions() when $default != null:
return $default(_that.roundTrip,_that.cityHours,_that.waitingHours);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@BoolFromJson()  bool roundTrip, @IntFromJson()  int cityHours, @IntFromJson()  int waitingHours)  $default,) {final _that = this;
switch (_that) {
case _RideOptions():
return $default(_that.roundTrip,_that.cityHours,_that.waitingHours);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@BoolFromJson()  bool roundTrip, @IntFromJson()  int cityHours, @IntFromJson()  int waitingHours)?  $default,) {final _that = this;
switch (_that) {
case _RideOptions() when $default != null:
return $default(_that.roundTrip,_that.cityHours,_that.waitingHours);case _:
  return null;
}
}
}

@JsonSerializable()

class _RideOptions extends RideOptions {
  const _RideOptions({@BoolFromJson() this.roundTrip = false, @IntFromJson() this.cityHours = 0, @IntFromJson() this.waitingHours = 0}): super._();
  factory _RideOptions.fromJson(Map<String, dynamic> json) => _$RideOptionsFromJson(json);

@override@JsonKey()@BoolFromJson() final  bool roundTrip;
@override@JsonKey()@IntFromJson() final  int cityHours;
@override@JsonKey()@IntFromJson() final  int waitingHours;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RideOptionsCopyWith<_RideOptions> get copyWith => __$RideOptionsCopyWithImpl<_RideOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RideOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RideOptions&&(identical(other.roundTrip, roundTrip) || other.roundTrip == roundTrip)&&(identical(other.cityHours, cityHours) || other.cityHours == cityHours)&&(identical(other.waitingHours, waitingHours) || other.waitingHours == waitingHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roundTrip,cityHours,waitingHours);
}

@override
String toString() {
    return 'RideOptions(roundTrip: $roundTrip, cityHours: $cityHours, waitingHours: $waitingHours)';
}
}

abstract mixin class _$RideOptionsCopyWith<$Res> implements $RideOptionsCopyWith<$Res> {
  factory _$RideOptionsCopyWith(_RideOptions value, $Res Function(_RideOptions) _then) = __$RideOptionsCopyWithImpl;
@override @useResult
$Res call({
@BoolFromJson() bool roundTrip,@IntFromJson() int cityHours,@IntFromJson() int waitingHours
});
}
class __$RideOptionsCopyWithImpl<$Res>
    implements _$RideOptionsCopyWith<$Res> {
  __$RideOptionsCopyWithImpl(this._self, this._then);

  final _RideOptions _self;
  final $Res Function(_RideOptions) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? roundTrip = null,Object? cityHours = null,Object? waitingHours = null,}) {
  return _then(_RideOptions(
roundTrip: null == roundTrip ? _self.roundTrip : roundTrip // ignore: cast_nullable_to_non_nullable
as bool,cityHours: null == cityHours ? _self.cityHours : cityHours // ignore: cast_nullable_to_non_nullable
as int,waitingHours: null == waitingHours ? _self.waitingHours : waitingHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

mixin _$QuoteClass {
@IntFromJson() int get vehicleTypeId; String get nameAr;@IntFromJson() int get seatsCount; String? get icon;
 String? get imageUrl;@IntFromJson() int get basePrice;@IntFromJson() int get seatPrice;
@IntFromJson() int get frontSeatPrice;
@BoolFromJson() bool get isDefault; List<PriceLine> get optionsBreakdown;@IntFromJson() int get total;
 List<QuoteTier> get tiers;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteClassCopyWith<QuoteClass> get copyWith => _$QuoteClassCopyWithImpl<QuoteClass>(this as QuoteClass, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as QuoteClass;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuoteClass&&(identical(other.vehicleTypeId, _this.vehicleTypeId) || other.vehicleTypeId == _this.vehicleTypeId)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.seatsCount, _this.seatsCount) || other.seatsCount == _this.seatsCount)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.basePrice, _this.basePrice) || other.basePrice == _this.basePrice)&&(identical(other.seatPrice, _this.seatPrice) || other.seatPrice == _this.seatPrice)&&(identical(other.frontSeatPrice, _this.frontSeatPrice) || other.frontSeatPrice == _this.frontSeatPrice)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault)&&const DeepCollectionEquality().equals(other.optionsBreakdown, _this.optionsBreakdown)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.tiers, _this.tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuoteClass;
  return Object.hash(runtimeType,_this.vehicleTypeId,_this.nameAr,_this.seatsCount,_this.icon,_this.imageUrl,_this.basePrice,_this.seatPrice,_this.frontSeatPrice,_this.isDefault,const DeepCollectionEquality().hash(_this.optionsBreakdown),_this.total,const DeepCollectionEquality().hash(_this.tiers));
}

@override
String toString() {
  final _this = this as QuoteClass;
  return 'QuoteClass(vehicleTypeId: ${_this.vehicleTypeId}, nameAr: ${_this.nameAr}, seatsCount: ${_this.seatsCount}, icon: ${_this.icon}, imageUrl: ${_this.imageUrl}, basePrice: ${_this.basePrice}, seatPrice: ${_this.seatPrice}, frontSeatPrice: ${_this.frontSeatPrice}, isDefault: ${_this.isDefault}, optionsBreakdown: ${_this.optionsBreakdown}, total: ${_this.total}, tiers: ${_this.tiers})';
}
}

abstract mixin class $QuoteClassCopyWith<$Res>  {
  factory $QuoteClassCopyWith(QuoteClass value, $Res Function(QuoteClass) _then) = _$QuoteClassCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int vehicleTypeId, String nameAr,@IntFromJson() int seatsCount, String? icon, String? imageUrl,@IntFromJson() int basePrice,@IntFromJson() int seatPrice,@IntFromJson() int frontSeatPrice,@BoolFromJson() bool isDefault, List<PriceLine> optionsBreakdown,@IntFromJson() int total, List<QuoteTier> tiers
});
}
class _$QuoteClassCopyWithImpl<$Res>
    implements $QuoteClassCopyWith<$Res> {
  _$QuoteClassCopyWithImpl(this._self, this._then);

  final QuoteClass _self;
  final $Res Function(QuoteClass) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? vehicleTypeId = null,Object? nameAr = null,Object? seatsCount = null,Object? icon = freezed,Object? imageUrl = freezed,Object? basePrice = null,Object? seatPrice = null,Object? frontSeatPrice = null,Object? isDefault = null,Object? optionsBreakdown = null,Object? total = null,Object? tiers = null,}) {
  return _then(QuoteClass(
vehicleTypeId: null == vehicleTypeId ? _self.vehicleTypeId : vehicleTypeId // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,seatsCount: null == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as int,seatPrice: null == seatPrice ? _self.seatPrice : seatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPrice: null == frontSeatPrice ? _self.frontSeatPrice : frontSeatPrice // ignore: cast_nullable_to_non_nullable
as int,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,optionsBreakdown: null == optionsBreakdown ? _self.optionsBreakdown : optionsBreakdown // ignore: cast_nullable_to_non_nullable
as List<PriceLine>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,tiers: null == tiers ? _self.tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<QuoteTier>,
  ));
}
}

extension QuoteClassPatterns on QuoteClass {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuoteClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuoteClass() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuoteClass value)  $default,){
final _that = this;
switch (_that) {
case _QuoteClass():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuoteClass value)?  $default,){
final _that = this;
switch (_that) {
case _QuoteClass() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int vehicleTypeId,  String nameAr, @IntFromJson()  int seatsCount,  String? icon,  String? imageUrl, @IntFromJson()  int basePrice, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice, @BoolFromJson()  bool isDefault,  List<PriceLine> optionsBreakdown, @IntFromJson()  int total,  List<QuoteTier> tiers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuoteClass() when $default != null:
return $default(_that.vehicleTypeId,_that.nameAr,_that.seatsCount,_that.icon,_that.imageUrl,_that.basePrice,_that.seatPrice,_that.frontSeatPrice,_that.isDefault,_that.optionsBreakdown,_that.total,_that.tiers);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int vehicleTypeId,  String nameAr, @IntFromJson()  int seatsCount,  String? icon,  String? imageUrl, @IntFromJson()  int basePrice, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice, @BoolFromJson()  bool isDefault,  List<PriceLine> optionsBreakdown, @IntFromJson()  int total,  List<QuoteTier> tiers)  $default,) {final _that = this;
switch (_that) {
case _QuoteClass():
return $default(_that.vehicleTypeId,_that.nameAr,_that.seatsCount,_that.icon,_that.imageUrl,_that.basePrice,_that.seatPrice,_that.frontSeatPrice,_that.isDefault,_that.optionsBreakdown,_that.total,_that.tiers);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int vehicleTypeId,  String nameAr, @IntFromJson()  int seatsCount,  String? icon,  String? imageUrl, @IntFromJson()  int basePrice, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice, @BoolFromJson()  bool isDefault,  List<PriceLine> optionsBreakdown, @IntFromJson()  int total,  List<QuoteTier> tiers)?  $default,) {final _that = this;
switch (_that) {
case _QuoteClass() when $default != null:
return $default(_that.vehicleTypeId,_that.nameAr,_that.seatsCount,_that.icon,_that.imageUrl,_that.basePrice,_that.seatPrice,_that.frontSeatPrice,_that.isDefault,_that.optionsBreakdown,_that.total,_that.tiers);case _:
  return null;
}
}
}

@JsonSerializable()

class _QuoteClass extends QuoteClass {
  const _QuoteClass({@IntFromJson() required this.vehicleTypeId, required this.nameAr, @IntFromJson() this.seatsCount = 4, this.icon, this.imageUrl, @IntFromJson() required this.basePrice, @IntFromJson() required this.seatPrice, @IntFromJson() this.frontSeatPrice = 0, @BoolFromJson() this.isDefault = false,  List<PriceLine> optionsBreakdown = const <PriceLine>[], @IntFromJson() required this.total,  List<QuoteTier> tiers = const <QuoteTier>[]}): _optionsBreakdown = optionsBreakdown,_tiers = tiers,super._();
  factory _QuoteClass.fromJson(Map<String, dynamic> json) => _$QuoteClassFromJson(json);

@override@IntFromJson() final  int vehicleTypeId;
@override final  String nameAr;
@override@JsonKey()@IntFromJson() final  int seatsCount;
@override final  String? icon;
@override final  String? imageUrl;
@override@IntFromJson() final  int basePrice;
@override@IntFromJson() final  int seatPrice;
@override@JsonKey()@IntFromJson() final  int frontSeatPrice;
@override@JsonKey()@BoolFromJson() final  bool isDefault;
 final  List<PriceLine> _optionsBreakdown;
@override@JsonKey() List<PriceLine> get optionsBreakdown {
  if (_optionsBreakdown is EqualUnmodifiableListView) return _optionsBreakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_optionsBreakdown);
}

@override@IntFromJson() final  int total;
 final  List<QuoteTier> _tiers;
@override@JsonKey() List<QuoteTier> get tiers {
  if (_tiers is EqualUnmodifiableListView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tiers);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteClassCopyWith<_QuoteClass> get copyWith => __$QuoteClassCopyWithImpl<_QuoteClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteClassToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuoteClass&&(identical(other.vehicleTypeId, vehicleTypeId) || other.vehicleTypeId == vehicleTypeId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.seatsCount, seatsCount) || other.seatsCount == seatsCount)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.seatPrice, seatPrice) || other.seatPrice == seatPrice)&&(identical(other.frontSeatPrice, frontSeatPrice) || other.frontSeatPrice == frontSeatPrice)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&const DeepCollectionEquality().equals(other.optionsBreakdown, _optionsBreakdown)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.tiers, _tiers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,vehicleTypeId,nameAr,seatsCount,icon,imageUrl,basePrice,seatPrice,frontSeatPrice,isDefault,const DeepCollectionEquality().hash(_optionsBreakdown),total,const DeepCollectionEquality().hash(_tiers));
}

@override
String toString() {
    return 'QuoteClass(vehicleTypeId: $vehicleTypeId, nameAr: $nameAr, seatsCount: $seatsCount, icon: $icon, imageUrl: $imageUrl, basePrice: $basePrice, seatPrice: $seatPrice, frontSeatPrice: $frontSeatPrice, isDefault: $isDefault, optionsBreakdown: $optionsBreakdown, total: $total, tiers: $tiers)';
}
}

abstract mixin class _$QuoteClassCopyWith<$Res> implements $QuoteClassCopyWith<$Res> {
  factory _$QuoteClassCopyWith(_QuoteClass value, $Res Function(_QuoteClass) _then) = __$QuoteClassCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int vehicleTypeId, String nameAr,@IntFromJson() int seatsCount, String? icon, String? imageUrl,@IntFromJson() int basePrice,@IntFromJson() int seatPrice,@IntFromJson() int frontSeatPrice,@BoolFromJson() bool isDefault, List<PriceLine> optionsBreakdown,@IntFromJson() int total, List<QuoteTier> tiers
});
}
class __$QuoteClassCopyWithImpl<$Res>
    implements _$QuoteClassCopyWith<$Res> {
  __$QuoteClassCopyWithImpl(this._self, this._then);

  final _QuoteClass _self;
  final $Res Function(_QuoteClass) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? vehicleTypeId = null,Object? nameAr = null,Object? seatsCount = null,Object? icon = freezed,Object? imageUrl = freezed,Object? basePrice = null,Object? seatPrice = null,Object? frontSeatPrice = null,Object? isDefault = null,Object? optionsBreakdown = null,Object? total = null,Object? tiers = null,}) {
  return _then(_QuoteClass(
vehicleTypeId: null == vehicleTypeId ? _self.vehicleTypeId : vehicleTypeId // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,seatsCount: null == seatsCount ? _self.seatsCount : seatsCount // ignore: cast_nullable_to_non_nullable
as int,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as int,seatPrice: null == seatPrice ? _self.seatPrice : seatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPrice: null == frontSeatPrice ? _self.frontSeatPrice : frontSeatPrice // ignore: cast_nullable_to_non_nullable
as int,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,optionsBreakdown: null == optionsBreakdown ? _self._optionsBreakdown : optionsBreakdown // ignore: cast_nullable_to_non_nullable
as List<PriceLine>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,tiers: null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as List<QuoteTier>,
  ));
}
}

mixin _$QuoteTier {
@IntFromJson() int get tierId; String get nameAr; String? get descriptionAr;@IntFromJson() int get pricePercent;@IntFromJson() int get basePrice;@IntFromJson() int get seatPrice;
@IntFromJson() int get frontSeatPrice;@IntFromJson() int get total;
@BoolFromJson() bool get isDefault;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteTierCopyWith<QuoteTier> get copyWith => _$QuoteTierCopyWithImpl<QuoteTier>(this as QuoteTier, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as QuoteTier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuoteTier&&(identical(other.tierId, _this.tierId) || other.tierId == _this.tierId)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.descriptionAr, _this.descriptionAr) || other.descriptionAr == _this.descriptionAr)&&(identical(other.pricePercent, _this.pricePercent) || other.pricePercent == _this.pricePercent)&&(identical(other.basePrice, _this.basePrice) || other.basePrice == _this.basePrice)&&(identical(other.seatPrice, _this.seatPrice) || other.seatPrice == _this.seatPrice)&&(identical(other.frontSeatPrice, _this.frontSeatPrice) || other.frontSeatPrice == _this.frontSeatPrice)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuoteTier;
  return Object.hash(runtimeType,_this.tierId,_this.nameAr,_this.descriptionAr,_this.pricePercent,_this.basePrice,_this.seatPrice,_this.frontSeatPrice,_this.total,_this.isDefault);
}

@override
String toString() {
  final _this = this as QuoteTier;
  return 'QuoteTier(tierId: ${_this.tierId}, nameAr: ${_this.nameAr}, descriptionAr: ${_this.descriptionAr}, pricePercent: ${_this.pricePercent}, basePrice: ${_this.basePrice}, seatPrice: ${_this.seatPrice}, frontSeatPrice: ${_this.frontSeatPrice}, total: ${_this.total}, isDefault: ${_this.isDefault})';
}
}

abstract mixin class $QuoteTierCopyWith<$Res>  {
  factory $QuoteTierCopyWith(QuoteTier value, $Res Function(QuoteTier) _then) = _$QuoteTierCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int tierId, String nameAr, String? descriptionAr,@IntFromJson() int pricePercent,@IntFromJson() int basePrice,@IntFromJson() int seatPrice,@IntFromJson() int frontSeatPrice,@IntFromJson() int total,@BoolFromJson() bool isDefault
});
}
class _$QuoteTierCopyWithImpl<$Res>
    implements $QuoteTierCopyWith<$Res> {
  _$QuoteTierCopyWithImpl(this._self, this._then);

  final QuoteTier _self;
  final $Res Function(QuoteTier) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? tierId = null,Object? nameAr = null,Object? descriptionAr = freezed,Object? pricePercent = null,Object? basePrice = null,Object? seatPrice = null,Object? frontSeatPrice = null,Object? total = null,Object? isDefault = null,}) {
  return _then(QuoteTier(
tierId: null == tierId ? _self.tierId : tierId // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,descriptionAr: freezed == descriptionAr ? _self.descriptionAr : descriptionAr // ignore: cast_nullable_to_non_nullable
as String?,pricePercent: null == pricePercent ? _self.pricePercent : pricePercent // ignore: cast_nullable_to_non_nullable
as int,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as int,seatPrice: null == seatPrice ? _self.seatPrice : seatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPrice: null == frontSeatPrice ? _self.frontSeatPrice : frontSeatPrice // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

extension QuoteTierPatterns on QuoteTier {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuoteTier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuoteTier() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuoteTier value)  $default,){
final _that = this;
switch (_that) {
case _QuoteTier():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuoteTier value)?  $default,){
final _that = this;
switch (_that) {
case _QuoteTier() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int tierId,  String nameAr,  String? descriptionAr, @IntFromJson()  int pricePercent, @IntFromJson()  int basePrice, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice, @IntFromJson()  int total, @BoolFromJson()  bool isDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuoteTier() when $default != null:
return $default(_that.tierId,_that.nameAr,_that.descriptionAr,_that.pricePercent,_that.basePrice,_that.seatPrice,_that.frontSeatPrice,_that.total,_that.isDefault);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int tierId,  String nameAr,  String? descriptionAr, @IntFromJson()  int pricePercent, @IntFromJson()  int basePrice, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice, @IntFromJson()  int total, @BoolFromJson()  bool isDefault)  $default,) {final _that = this;
switch (_that) {
case _QuoteTier():
return $default(_that.tierId,_that.nameAr,_that.descriptionAr,_that.pricePercent,_that.basePrice,_that.seatPrice,_that.frontSeatPrice,_that.total,_that.isDefault);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int tierId,  String nameAr,  String? descriptionAr, @IntFromJson()  int pricePercent, @IntFromJson()  int basePrice, @IntFromJson()  int seatPrice, @IntFromJson()  int frontSeatPrice, @IntFromJson()  int total, @BoolFromJson()  bool isDefault)?  $default,) {final _that = this;
switch (_that) {
case _QuoteTier() when $default != null:
return $default(_that.tierId,_that.nameAr,_that.descriptionAr,_that.pricePercent,_that.basePrice,_that.seatPrice,_that.frontSeatPrice,_that.total,_that.isDefault);case _:
  return null;
}
}
}

@JsonSerializable()

class _QuoteTier implements QuoteTier {
  const _QuoteTier({@IntFromJson() required this.tierId, required this.nameAr, this.descriptionAr, @IntFromJson() this.pricePercent = 0, @IntFromJson() required this.basePrice, @IntFromJson() required this.seatPrice, @IntFromJson() this.frontSeatPrice = 0, @IntFromJson() required this.total, @BoolFromJson() this.isDefault = false});
  factory _QuoteTier.fromJson(Map<String, dynamic> json) => _$QuoteTierFromJson(json);

@override@IntFromJson() final  int tierId;
@override final  String nameAr;
@override final  String? descriptionAr;
@override@JsonKey()@IntFromJson() final  int pricePercent;
@override@IntFromJson() final  int basePrice;
@override@IntFromJson() final  int seatPrice;
@override@JsonKey()@IntFromJson() final  int frontSeatPrice;
@override@IntFromJson() final  int total;
@override@JsonKey()@BoolFromJson() final  bool isDefault;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteTierCopyWith<_QuoteTier> get copyWith => __$QuoteTierCopyWithImpl<_QuoteTier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteTierToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuoteTier&&(identical(other.tierId, tierId) || other.tierId == tierId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.descriptionAr, descriptionAr) || other.descriptionAr == descriptionAr)&&(identical(other.pricePercent, pricePercent) || other.pricePercent == pricePercent)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.seatPrice, seatPrice) || other.seatPrice == seatPrice)&&(identical(other.frontSeatPrice, frontSeatPrice) || other.frontSeatPrice == frontSeatPrice)&&(identical(other.total, total) || other.total == total)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tierId,nameAr,descriptionAr,pricePercent,basePrice,seatPrice,frontSeatPrice,total,isDefault);
}

@override
String toString() {
    return 'QuoteTier(tierId: $tierId, nameAr: $nameAr, descriptionAr: $descriptionAr, pricePercent: $pricePercent, basePrice: $basePrice, seatPrice: $seatPrice, frontSeatPrice: $frontSeatPrice, total: $total, isDefault: $isDefault)';
}
}

abstract mixin class _$QuoteTierCopyWith<$Res> implements $QuoteTierCopyWith<$Res> {
  factory _$QuoteTierCopyWith(_QuoteTier value, $Res Function(_QuoteTier) _then) = __$QuoteTierCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int tierId, String nameAr, String? descriptionAr,@IntFromJson() int pricePercent,@IntFromJson() int basePrice,@IntFromJson() int seatPrice,@IntFromJson() int frontSeatPrice,@IntFromJson() int total,@BoolFromJson() bool isDefault
});
}
class __$QuoteTierCopyWithImpl<$Res>
    implements _$QuoteTierCopyWith<$Res> {
  __$QuoteTierCopyWithImpl(this._self, this._then);

  final _QuoteTier _self;
  final $Res Function(_QuoteTier) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? tierId = null,Object? nameAr = null,Object? descriptionAr = freezed,Object? pricePercent = null,Object? basePrice = null,Object? seatPrice = null,Object? frontSeatPrice = null,Object? total = null,Object? isDefault = null,}) {
  return _then(_QuoteTier(
tierId: null == tierId ? _self.tierId : tierId // ignore: cast_nullable_to_non_nullable
as int,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,descriptionAr: freezed == descriptionAr ? _self.descriptionAr : descriptionAr // ignore: cast_nullable_to_non_nullable
as String?,pricePercent: null == pricePercent ? _self.pricePercent : pricePercent // ignore: cast_nullable_to_non_nullable
as int,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as int,seatPrice: null == seatPrice ? _self.seatPrice : seatPrice // ignore: cast_nullable_to_non_nullable
as int,frontSeatPrice: null == frontSeatPrice ? _self.frontSeatPrice : frontSeatPrice // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

mixin _$Quote {
 String get quoteId;@DateTimeIsoConverter() DateTime get expiresAt; GovernorateRef get fromGovernorate; GovernorateRef get toGovernorate; RouteInfo? get route;
@BoolFromJson() bool get frontSeat; List<QuoteClass> get classes;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteCopyWith<Quote> get copyWith => _$QuoteCopyWithImpl<Quote>(this as Quote, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as Quote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Quote&&(identical(other.quoteId, _this.quoteId) || other.quoteId == _this.quoteId)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.fromGovernorate, _this.fromGovernorate) || other.fromGovernorate == _this.fromGovernorate)&&(identical(other.toGovernorate, _this.toGovernorate) || other.toGovernorate == _this.toGovernorate)&&(identical(other.route, _this.route) || other.route == _this.route)&&(identical(other.frontSeat, _this.frontSeat) || other.frontSeat == _this.frontSeat)&&const DeepCollectionEquality().equals(other.classes, _this.classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Quote;
  return Object.hash(runtimeType,_this.quoteId,_this.expiresAt,_this.fromGovernorate,_this.toGovernorate,_this.route,_this.frontSeat,const DeepCollectionEquality().hash(_this.classes));
}

@override
String toString() {
  final _this = this as Quote;
  return 'Quote(quoteId: ${_this.quoteId}, expiresAt: ${_this.expiresAt}, fromGovernorate: ${_this.fromGovernorate}, toGovernorate: ${_this.toGovernorate}, route: ${_this.route}, frontSeat: ${_this.frontSeat}, classes: ${_this.classes})';
}
}

abstract mixin class $QuoteCopyWith<$Res>  {
  factory $QuoteCopyWith(Quote value, $Res Function(Quote) _then) = _$QuoteCopyWithImpl;
@useResult
$Res call({
 String quoteId,@DateTimeIsoConverter() DateTime expiresAt, GovernorateRef fromGovernorate, GovernorateRef toGovernorate, RouteInfo? route,@BoolFromJson() bool frontSeat, List<QuoteClass> classes
});

$GovernorateRefCopyWith<$Res> get fromGovernorate;$GovernorateRefCopyWith<$Res> get toGovernorate;$RouteInfoCopyWith<$Res>? get route;
}
class _$QuoteCopyWithImpl<$Res>
    implements $QuoteCopyWith<$Res> {
  _$QuoteCopyWithImpl(this._self, this._then);

  final Quote _self;
  final $Res Function(Quote) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? quoteId = null,Object? expiresAt = null,Object? fromGovernorate = null,Object? toGovernorate = null,Object? route = freezed,Object? frontSeat = null,Object? classes = null,}) {
  return _then(Quote(
quoteId: null == quoteId ? _self.quoteId : quoteId // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,fromGovernorate: null == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef,toGovernorate: null == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as RouteInfo?,frontSeat: null == frontSeat ? _self.frontSeat : frontSeat // ignore: cast_nullable_to_non_nullable
as bool,classes: null == classes ? _self.classes : classes // ignore: cast_nullable_to_non_nullable
as List<QuoteClass>,
  ));
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res> get fromGovernorate {
  return $GovernorateRefCopyWith<$Res>(_self.fromGovernorate, (value) {
    return _then(_self.copyWith(fromGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res> get toGovernorate {
  return $GovernorateRefCopyWith<$Res>(_self.toGovernorate, (value) {
    return _then(_self.copyWith(toGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RouteInfoCopyWith<$Res>? get route {
    if (_self.route == null) {
    return null;
  }

  return $RouteInfoCopyWith<$Res>(_self.route!, (value) {
    return _then(_self.copyWith(route: value));
  });
}
}

extension QuotePatterns on Quote {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Quote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Quote value)  $default,){
final _that = this;
switch (_that) {
case _Quote():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Quote value)?  $default,){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String quoteId, @DateTimeIsoConverter()  DateTime expiresAt,  GovernorateRef fromGovernorate,  GovernorateRef toGovernorate,  RouteInfo? route, @BoolFromJson()  bool frontSeat,  List<QuoteClass> classes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.quoteId,_that.expiresAt,_that.fromGovernorate,_that.toGovernorate,_that.route,_that.frontSeat,_that.classes);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String quoteId, @DateTimeIsoConverter()  DateTime expiresAt,  GovernorateRef fromGovernorate,  GovernorateRef toGovernorate,  RouteInfo? route, @BoolFromJson()  bool frontSeat,  List<QuoteClass> classes)  $default,) {final _that = this;
switch (_that) {
case _Quote():
return $default(_that.quoteId,_that.expiresAt,_that.fromGovernorate,_that.toGovernorate,_that.route,_that.frontSeat,_that.classes);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String quoteId, @DateTimeIsoConverter()  DateTime expiresAt,  GovernorateRef fromGovernorate,  GovernorateRef toGovernorate,  RouteInfo? route, @BoolFromJson()  bool frontSeat,  List<QuoteClass> classes)?  $default,) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.quoteId,_that.expiresAt,_that.fromGovernorate,_that.toGovernorate,_that.route,_that.frontSeat,_that.classes);case _:
  return null;
}
}
}

@JsonSerializable()

class _Quote extends Quote {
  const _Quote({required this.quoteId, @DateTimeIsoConverter() required this.expiresAt, required this.fromGovernorate, required this.toGovernorate, this.route, @BoolFromJson() this.frontSeat = false,  List<QuoteClass> classes = const <QuoteClass>[]}): _classes = classes,super._();
  factory _Quote.fromJson(Map<String, dynamic> json) => _$QuoteFromJson(json);

@override final  String quoteId;
@override@DateTimeIsoConverter() final  DateTime expiresAt;
@override final  GovernorateRef fromGovernorate;
@override final  GovernorateRef toGovernorate;
@override final  RouteInfo? route;
@override@JsonKey()@BoolFromJson() final  bool frontSeat;
 final  List<QuoteClass> _classes;
@override@JsonKey() List<QuoteClass> get classes {
  if (_classes is EqualUnmodifiableListView) return _classes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_classes);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteCopyWith<_Quote> get copyWith => __$QuoteCopyWithImpl<_Quote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Quote&&(identical(other.quoteId, quoteId) || other.quoteId == quoteId)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.fromGovernorate, fromGovernorate) || other.fromGovernorate == fromGovernorate)&&(identical(other.toGovernorate, toGovernorate) || other.toGovernorate == toGovernorate)&&(identical(other.route, route) || other.route == route)&&(identical(other.frontSeat, frontSeat) || other.frontSeat == frontSeat)&&const DeepCollectionEquality().equals(other.classes, _classes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,quoteId,expiresAt,fromGovernorate,toGovernorate,route,frontSeat,const DeepCollectionEquality().hash(_classes));
}

@override
String toString() {
    return 'Quote(quoteId: $quoteId, expiresAt: $expiresAt, fromGovernorate: $fromGovernorate, toGovernorate: $toGovernorate, route: $route, frontSeat: $frontSeat, classes: $classes)';
}
}

abstract mixin class _$QuoteCopyWith<$Res> implements $QuoteCopyWith<$Res> {
  factory _$QuoteCopyWith(_Quote value, $Res Function(_Quote) _then) = __$QuoteCopyWithImpl;
@override @useResult
$Res call({
 String quoteId,@DateTimeIsoConverter() DateTime expiresAt, GovernorateRef fromGovernorate, GovernorateRef toGovernorate, RouteInfo? route,@BoolFromJson() bool frontSeat, List<QuoteClass> classes
});

@override $GovernorateRefCopyWith<$Res> get fromGovernorate;@override $GovernorateRefCopyWith<$Res> get toGovernorate;@override $RouteInfoCopyWith<$Res>? get route;
}
class __$QuoteCopyWithImpl<$Res>
    implements _$QuoteCopyWith<$Res> {
  __$QuoteCopyWithImpl(this._self, this._then);

  final _Quote _self;
  final $Res Function(_Quote) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? quoteId = null,Object? expiresAt = null,Object? fromGovernorate = null,Object? toGovernorate = null,Object? route = freezed,Object? frontSeat = null,Object? classes = null,}) {
  return _then(_Quote(
quoteId: null == quoteId ? _self.quoteId : quoteId // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,fromGovernorate: null == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef,toGovernorate: null == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as RouteInfo?,frontSeat: null == frontSeat ? _self.frontSeat : frontSeat // ignore: cast_nullable_to_non_nullable
as bool,classes: null == classes ? _self._classes : classes // ignore: cast_nullable_to_non_nullable
as List<QuoteClass>,
  ));
}

@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res> get fromGovernorate {
  return $GovernorateRefCopyWith<$Res>(_self.fromGovernorate, (value) {
    return _then(_self.copyWith(fromGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res> get toGovernorate {
  return $GovernorateRefCopyWith<$Res>(_self.toGovernorate, (value) {
    return _then(_self.copyWith(toGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RouteInfoCopyWith<$Res>? get route {
    if (_self.route == null) {
    return null;
  }

  return $RouteInfoCopyWith<$Res>(_self.route!, (value) {
    return _then(_self.copyWith(route: value));
  });
}
}

// dart format on
