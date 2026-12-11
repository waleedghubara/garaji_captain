// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$CaptainLocation {
@NumFromJson() double get lat;@NumFromJson() double get lng;@NullableNumFromJson() double? get heading;@DateTimeIsoConverter() DateTime get updatedAt;@NullableIntFromJson() int? get etaS;@NullableIntFromJson() int? get distanceM;
 List<TrailPoint> get trail; bool get snapped;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CaptainLocationCopyWith<CaptainLocation> get copyWith => _$CaptainLocationCopyWithImpl<CaptainLocation>(this as CaptainLocation, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as CaptainLocation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CaptainLocation&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.heading, _this.heading) || other.heading == _this.heading)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.etaS, _this.etaS) || other.etaS == _this.etaS)&&(identical(other.distanceM, _this.distanceM) || other.distanceM == _this.distanceM)&&const DeepCollectionEquality().equals(other.trail, _this.trail)&&(identical(other.snapped, _this.snapped) || other.snapped == _this.snapped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CaptainLocation;
  return Object.hash(runtimeType,_this.lat,_this.lng,_this.heading,_this.updatedAt,_this.etaS,_this.distanceM,const DeepCollectionEquality().hash(_this.trail),_this.snapped);
}

@override
String toString() {
  final _this = this as CaptainLocation;
  return 'CaptainLocation(lat: ${_this.lat}, lng: ${_this.lng}, heading: ${_this.heading}, updatedAt: ${_this.updatedAt}, etaS: ${_this.etaS}, distanceM: ${_this.distanceM}, trail: ${_this.trail}, snapped: ${_this.snapped})';
}
}

abstract mixin class $CaptainLocationCopyWith<$Res>  {
  factory $CaptainLocationCopyWith(CaptainLocation value, $Res Function(CaptainLocation) _then) = _$CaptainLocationCopyWithImpl;
@useResult
$Res call({
@NumFromJson() double lat,@NumFromJson() double lng,@NullableNumFromJson() double? heading,@DateTimeIsoConverter() DateTime updatedAt,@NullableIntFromJson() int? etaS,@NullableIntFromJson() int? distanceM, List<TrailPoint> trail, bool snapped
});
}
class _$CaptainLocationCopyWithImpl<$Res>
    implements $CaptainLocationCopyWith<$Res> {
  _$CaptainLocationCopyWithImpl(this._self, this._then);

  final CaptainLocation _self;
  final $Res Function(CaptainLocation) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,Object? heading = freezed,Object? updatedAt = null,Object? etaS = freezed,Object? distanceM = freezed,Object? trail = null,Object? snapped = null,}) {
  return _then(CaptainLocation(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,etaS: freezed == etaS ? _self.etaS : etaS // ignore: cast_nullable_to_non_nullable
as int?,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as int?,trail: null == trail ? _self.trail : trail // ignore: cast_nullable_to_non_nullable
as List<TrailPoint>,snapped: null == snapped ? _self.snapped : snapped // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

extension CaptainLocationPatterns on CaptainLocation {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CaptainLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CaptainLocation() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CaptainLocation value)  $default,){
final _that = this;
switch (_that) {
case _CaptainLocation():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CaptainLocation value)?  $default,){
final _that = this;
switch (_that) {
case _CaptainLocation() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@NumFromJson()  double lat, @NumFromJson()  double lng, @NullableNumFromJson()  double? heading, @DateTimeIsoConverter()  DateTime updatedAt, @NullableIntFromJson()  int? etaS, @NullableIntFromJson()  int? distanceM,  List<TrailPoint> trail,  bool snapped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CaptainLocation() when $default != null:
return $default(_that.lat,_that.lng,_that.heading,_that.updatedAt,_that.etaS,_that.distanceM,_that.trail,_that.snapped);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@NumFromJson()  double lat, @NumFromJson()  double lng, @NullableNumFromJson()  double? heading, @DateTimeIsoConverter()  DateTime updatedAt, @NullableIntFromJson()  int? etaS, @NullableIntFromJson()  int? distanceM,  List<TrailPoint> trail,  bool snapped)  $default,) {final _that = this;
switch (_that) {
case _CaptainLocation():
return $default(_that.lat,_that.lng,_that.heading,_that.updatedAt,_that.etaS,_that.distanceM,_that.trail,_that.snapped);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@NumFromJson()  double lat, @NumFromJson()  double lng, @NullableNumFromJson()  double? heading, @DateTimeIsoConverter()  DateTime updatedAt, @NullableIntFromJson()  int? etaS, @NullableIntFromJson()  int? distanceM,  List<TrailPoint> trail,  bool snapped)?  $default,) {final _that = this;
switch (_that) {
case _CaptainLocation() when $default != null:
return $default(_that.lat,_that.lng,_that.heading,_that.updatedAt,_that.etaS,_that.distanceM,_that.trail,_that.snapped);case _:
  return null;
}
}
}

@JsonSerializable()

class _CaptainLocation implements CaptainLocation {
  const _CaptainLocation({@NumFromJson() required this.lat, @NumFromJson() required this.lng, @NullableNumFromJson() this.heading, @DateTimeIsoConverter() required this.updatedAt, @NullableIntFromJson() this.etaS, @NullableIntFromJson() this.distanceM,  List<TrailPoint> trail = const <TrailPoint>[], this.snapped = false}): _trail = trail;
  factory _CaptainLocation.fromJson(Map<String, dynamic> json) => _$CaptainLocationFromJson(json);

@override@NumFromJson() final  double lat;
@override@NumFromJson() final  double lng;
@override@NullableNumFromJson() final  double? heading;
@override@DateTimeIsoConverter() final  DateTime updatedAt;
@override@NullableIntFromJson() final  int? etaS;
@override@NullableIntFromJson() final  int? distanceM;
 final  List<TrailPoint> _trail;
@override@JsonKey() List<TrailPoint> get trail {
  if (_trail is EqualUnmodifiableListView) return _trail;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trail);
}

@override@JsonKey() final  bool snapped;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CaptainLocationCopyWith<_CaptainLocation> get copyWith => __$CaptainLocationCopyWithImpl<_CaptainLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CaptainLocationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CaptainLocation&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.heading, heading) || other.heading == heading)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.etaS, etaS) || other.etaS == etaS)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&const DeepCollectionEquality().equals(other.trail, _trail)&&(identical(other.snapped, snapped) || other.snapped == snapped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lat,lng,heading,updatedAt,etaS,distanceM,const DeepCollectionEquality().hash(_trail),snapped);
}

@override
String toString() {
    return 'CaptainLocation(lat: $lat, lng: $lng, heading: $heading, updatedAt: $updatedAt, etaS: $etaS, distanceM: $distanceM, trail: $trail, snapped: $snapped)';
}
}

abstract mixin class _$CaptainLocationCopyWith<$Res> implements $CaptainLocationCopyWith<$Res> {
  factory _$CaptainLocationCopyWith(_CaptainLocation value, $Res Function(_CaptainLocation) _then) = __$CaptainLocationCopyWithImpl;
@override @useResult
$Res call({
@NumFromJson() double lat,@NumFromJson() double lng,@NullableNumFromJson() double? heading,@DateTimeIsoConverter() DateTime updatedAt,@NullableIntFromJson() int? etaS,@NullableIntFromJson() int? distanceM, List<TrailPoint> trail, bool snapped
});
}
class __$CaptainLocationCopyWithImpl<$Res>
    implements _$CaptainLocationCopyWith<$Res> {
  __$CaptainLocationCopyWithImpl(this._self, this._then);

  final _CaptainLocation _self;
  final $Res Function(_CaptainLocation) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,Object? heading = freezed,Object? updatedAt = null,Object? etaS = freezed,Object? distanceM = freezed,Object? trail = null,Object? snapped = null,}) {
  return _then(_CaptainLocation(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,heading: freezed == heading ? _self.heading : heading // ignore: cast_nullable_to_non_nullable
as double?,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,etaS: freezed == etaS ? _self.etaS : etaS // ignore: cast_nullable_to_non_nullable
as int?,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as int?,trail: null == trail ? _self._trail : trail // ignore: cast_nullable_to_non_nullable
as List<TrailPoint>,snapped: null == snapped ? _self.snapped : snapped // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
}

mixin _$TrailPoint {
@NumFromJson() double get lat;@NumFromJson() double get lng;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrailPointCopyWith<TrailPoint> get copyWith => _$TrailPointCopyWithImpl<TrailPoint>(this as TrailPoint, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as TrailPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrailPoint&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrailPoint;
  return Object.hash(runtimeType,_this.lat,_this.lng);
}

@override
String toString() {
  final _this = this as TrailPoint;
  return 'TrailPoint(lat: ${_this.lat}, lng: ${_this.lng})';
}
}

abstract mixin class $TrailPointCopyWith<$Res>  {
  factory $TrailPointCopyWith(TrailPoint value, $Res Function(TrailPoint) _then) = _$TrailPointCopyWithImpl;
@useResult
$Res call({
@NumFromJson() double lat,@NumFromJson() double lng
});
}
class _$TrailPointCopyWithImpl<$Res>
    implements $TrailPointCopyWith<$Res> {
  _$TrailPointCopyWithImpl(this._self, this._then);

  final TrailPoint _self;
  final $Res Function(TrailPoint) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(TrailPoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
}

extension TrailPointPatterns on TrailPoint {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrailPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrailPoint() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrailPoint value)  $default,){
final _that = this;
switch (_that) {
case _TrailPoint():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrailPoint value)?  $default,){
final _that = this;
switch (_that) {
case _TrailPoint() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@NumFromJson()  double lat, @NumFromJson()  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrailPoint() when $default != null:
return $default(_that.lat,_that.lng);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@NumFromJson()  double lat, @NumFromJson()  double lng)  $default,) {final _that = this;
switch (_that) {
case _TrailPoint():
return $default(_that.lat,_that.lng);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@NumFromJson()  double lat, @NumFromJson()  double lng)?  $default,) {final _that = this;
switch (_that) {
case _TrailPoint() when $default != null:
return $default(_that.lat,_that.lng);case _:
  return null;
}
}
}

@JsonSerializable()

class _TrailPoint implements TrailPoint {
  const _TrailPoint({@NumFromJson() required this.lat, @NumFromJson() required this.lng});
  factory _TrailPoint.fromJson(Map<String, dynamic> json) => _$TrailPointFromJson(json);

@override@NumFromJson() final  double lat;
@override@NumFromJson() final  double lng;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrailPointCopyWith<_TrailPoint> get copyWith => __$TrailPointCopyWithImpl<_TrailPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrailPointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrailPoint&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lat,lng);
}

@override
String toString() {
    return 'TrailPoint(lat: $lat, lng: $lng)';
}
}

abstract mixin class _$TrailPointCopyWith<$Res> implements $TrailPointCopyWith<$Res> {
  factory _$TrailPointCopyWith(_TrailPoint value, $Res Function(_TrailPoint) _then) = __$TrailPointCopyWithImpl;
@override @useResult
$Res call({
@NumFromJson() double lat,@NumFromJson() double lng
});
}
class __$TrailPointCopyWithImpl<$Res>
    implements _$TrailPointCopyWith<$Res> {
  __$TrailPointCopyWithImpl(this._self, this._then);

  final _TrailPoint _self;
  final $Res Function(_TrailPoint) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(_TrailPoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
}

mixin _$SeatTrip {
@IntFromJson() int get seatsTotal;@IntFromJson() int get seatsTaken;@JsonKey(unknownEnumValue: TripStatus.unknown) TripStatus get status;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SeatTripCopyWith<SeatTrip> get copyWith => _$SeatTripCopyWithImpl<SeatTrip>(this as SeatTrip, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as SeatTrip;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SeatTrip&&(identical(other.seatsTotal, _this.seatsTotal) || other.seatsTotal == _this.seatsTotal)&&(identical(other.seatsTaken, _this.seatsTaken) || other.seatsTaken == _this.seatsTaken)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SeatTrip;
  return Object.hash(runtimeType,_this.seatsTotal,_this.seatsTaken,_this.status);
}

@override
String toString() {
  final _this = this as SeatTrip;
  return 'SeatTrip(seatsTotal: ${_this.seatsTotal}, seatsTaken: ${_this.seatsTaken}, status: ${_this.status})';
}
}

abstract mixin class $SeatTripCopyWith<$Res>  {
  factory $SeatTripCopyWith(SeatTrip value, $Res Function(SeatTrip) _then) = _$SeatTripCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int seatsTotal,@IntFromJson() int seatsTaken,@JsonKey(unknownEnumValue: TripStatus.unknown) TripStatus status
});
}
class _$SeatTripCopyWithImpl<$Res>
    implements $SeatTripCopyWith<$Res> {
  _$SeatTripCopyWithImpl(this._self, this._then);

  final SeatTrip _self;
  final $Res Function(SeatTrip) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? seatsTotal = null,Object? seatsTaken = null,Object? status = null,}) {
  return _then(SeatTrip(
seatsTotal: null == seatsTotal ? _self.seatsTotal : seatsTotal // ignore: cast_nullable_to_non_nullable
as int,seatsTaken: null == seatsTaken ? _self.seatsTaken : seatsTaken // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TripStatus,
  ));
}
}

extension SeatTripPatterns on SeatTrip {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SeatTrip value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SeatTrip() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SeatTrip value)  $default,){
final _that = this;
switch (_that) {
case _SeatTrip():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SeatTrip value)?  $default,){
final _that = this;
switch (_that) {
case _SeatTrip() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int seatsTotal, @IntFromJson()  int seatsTaken, @JsonKey(unknownEnumValue: TripStatus.unknown)  TripStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SeatTrip() when $default != null:
return $default(_that.seatsTotal,_that.seatsTaken,_that.status);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int seatsTotal, @IntFromJson()  int seatsTaken, @JsonKey(unknownEnumValue: TripStatus.unknown)  TripStatus status)  $default,) {final _that = this;
switch (_that) {
case _SeatTrip():
return $default(_that.seatsTotal,_that.seatsTaken,_that.status);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int seatsTotal, @IntFromJson()  int seatsTaken, @JsonKey(unknownEnumValue: TripStatus.unknown)  TripStatus status)?  $default,) {final _that = this;
switch (_that) {
case _SeatTrip() when $default != null:
return $default(_that.seatsTotal,_that.seatsTaken,_that.status);case _:
  return null;
}
}
}

@JsonSerializable()

class _SeatTrip extends SeatTrip {
  const _SeatTrip({@IntFromJson() required this.seatsTotal, @IntFromJson() required this.seatsTaken, @JsonKey(unknownEnumValue: TripStatus.unknown) this.status = TripStatus.open}): super._();
  factory _SeatTrip.fromJson(Map<String, dynamic> json) => _$SeatTripFromJson(json);

@override@IntFromJson() final  int seatsTotal;
@override@IntFromJson() final  int seatsTaken;
@override@JsonKey(unknownEnumValue: TripStatus.unknown) final  TripStatus status;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SeatTripCopyWith<_SeatTrip> get copyWith => __$SeatTripCopyWithImpl<_SeatTrip>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SeatTripToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SeatTrip&&(identical(other.seatsTotal, seatsTotal) || other.seatsTotal == seatsTotal)&&(identical(other.seatsTaken, seatsTaken) || other.seatsTaken == seatsTaken)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,seatsTotal,seatsTaken,status);
}

@override
String toString() {
    return 'SeatTrip(seatsTotal: $seatsTotal, seatsTaken: $seatsTaken, status: $status)';
}
}

abstract mixin class _$SeatTripCopyWith<$Res> implements $SeatTripCopyWith<$Res> {
  factory _$SeatTripCopyWith(_SeatTrip value, $Res Function(_SeatTrip) _then) = __$SeatTripCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int seatsTotal,@IntFromJson() int seatsTaken,@JsonKey(unknownEnumValue: TripStatus.unknown) TripStatus status
});
}
class __$SeatTripCopyWithImpl<$Res>
    implements _$SeatTripCopyWith<$Res> {
  __$SeatTripCopyWithImpl(this._self, this._then);

  final _SeatTrip _self;
  final $Res Function(_SeatTrip) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? seatsTotal = null,Object? seatsTaken = null,Object? status = null,}) {
  return _then(_SeatTrip(
seatsTotal: null == seatsTotal ? _self.seatsTotal : seatsTotal // ignore: cast_nullable_to_non_nullable
as int,seatsTaken: null == seatsTaken ? _self.seatsTaken : seatsTaken // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TripStatus,
  ));
}
}

mixin _$RideTimelineEntry {
@JsonKey(unknownEnumValue: RideStatus.unknown) RideStatus get status;@DateTimeIsoConverter() DateTime get at;@JsonKey(unknownEnumValue: ActorType.unknown) ActorType get actorType;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RideTimelineEntryCopyWith<RideTimelineEntry> get copyWith => _$RideTimelineEntryCopyWithImpl<RideTimelineEntry>(this as RideTimelineEntry, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as RideTimelineEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RideTimelineEntry&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.actorType, _this.actorType) || other.actorType == _this.actorType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RideTimelineEntry;
  return Object.hash(runtimeType,_this.status,_this.at,_this.actorType);
}

@override
String toString() {
  final _this = this as RideTimelineEntry;
  return 'RideTimelineEntry(status: ${_this.status}, at: ${_this.at}, actorType: ${_this.actorType})';
}
}

abstract mixin class $RideTimelineEntryCopyWith<$Res>  {
  factory $RideTimelineEntryCopyWith(RideTimelineEntry value, $Res Function(RideTimelineEntry) _then) = _$RideTimelineEntryCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: RideStatus.unknown) RideStatus status,@DateTimeIsoConverter() DateTime at,@JsonKey(unknownEnumValue: ActorType.unknown) ActorType actorType
});
}
class _$RideTimelineEntryCopyWithImpl<$Res>
    implements $RideTimelineEntryCopyWith<$Res> {
  _$RideTimelineEntryCopyWithImpl(this._self, this._then);

  final RideTimelineEntry _self;
  final $Res Function(RideTimelineEntry) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? at = null,Object? actorType = null,}) {
  return _then(RideTimelineEntry(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RideStatus,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,actorType: null == actorType ? _self.actorType : actorType // ignore: cast_nullable_to_non_nullable
as ActorType,
  ));
}
}

extension RideTimelineEntryPatterns on RideTimelineEntry {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RideTimelineEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RideTimelineEntry() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RideTimelineEntry value)  $default,){
final _that = this;
switch (_that) {
case _RideTimelineEntry():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RideTimelineEntry value)?  $default,){
final _that = this;
switch (_that) {
case _RideTimelineEntry() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: RideStatus.unknown)  RideStatus status, @DateTimeIsoConverter()  DateTime at, @JsonKey(unknownEnumValue: ActorType.unknown)  ActorType actorType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RideTimelineEntry() when $default != null:
return $default(_that.status,_that.at,_that.actorType);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: RideStatus.unknown)  RideStatus status, @DateTimeIsoConverter()  DateTime at, @JsonKey(unknownEnumValue: ActorType.unknown)  ActorType actorType)  $default,) {final _that = this;
switch (_that) {
case _RideTimelineEntry():
return $default(_that.status,_that.at,_that.actorType);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: RideStatus.unknown)  RideStatus status, @DateTimeIsoConverter()  DateTime at, @JsonKey(unknownEnumValue: ActorType.unknown)  ActorType actorType)?  $default,) {final _that = this;
switch (_that) {
case _RideTimelineEntry() when $default != null:
return $default(_that.status,_that.at,_that.actorType);case _:
  return null;
}
}
}

@JsonSerializable()

class _RideTimelineEntry implements RideTimelineEntry {
  const _RideTimelineEntry({@JsonKey(unknownEnumValue: RideStatus.unknown) required this.status, @DateTimeIsoConverter() required this.at, @JsonKey(unknownEnumValue: ActorType.unknown) this.actorType = ActorType.system});
  factory _RideTimelineEntry.fromJson(Map<String, dynamic> json) => _$RideTimelineEntryFromJson(json);

@override@JsonKey(unknownEnumValue: RideStatus.unknown) final  RideStatus status;
@override@DateTimeIsoConverter() final  DateTime at;
@override@JsonKey(unknownEnumValue: ActorType.unknown) final  ActorType actorType;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RideTimelineEntryCopyWith<_RideTimelineEntry> get copyWith => __$RideTimelineEntryCopyWithImpl<_RideTimelineEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RideTimelineEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RideTimelineEntry&&(identical(other.status, status) || other.status == status)&&(identical(other.at, at) || other.at == at)&&(identical(other.actorType, actorType) || other.actorType == actorType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,at,actorType);
}

@override
String toString() {
    return 'RideTimelineEntry(status: $status, at: $at, actorType: $actorType)';
}
}

abstract mixin class _$RideTimelineEntryCopyWith<$Res> implements $RideTimelineEntryCopyWith<$Res> {
  factory _$RideTimelineEntryCopyWith(_RideTimelineEntry value, $Res Function(_RideTimelineEntry) _then) = __$RideTimelineEntryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: RideStatus.unknown) RideStatus status,@DateTimeIsoConverter() DateTime at,@JsonKey(unknownEnumValue: ActorType.unknown) ActorType actorType
});
}
class __$RideTimelineEntryCopyWithImpl<$Res>
    implements _$RideTimelineEntryCopyWith<$Res> {
  __$RideTimelineEntryCopyWithImpl(this._self, this._then);

  final _RideTimelineEntry _self;
  final $Res Function(_RideTimelineEntry) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? at = null,Object? actorType = null,}) {
  return _then(_RideTimelineEntry(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RideStatus,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,actorType: null == actorType ? _self.actorType : actorType // ignore: cast_nullable_to_non_nullable
as ActorType,
  ));
}
}

mixin _$Ride {
@IntFromJson() int get id;@JsonKey(unknownEnumValue: RideStatus.unknown) RideStatus get status;@JsonKey(unknownEnumValue: RideMode.unknown) RideMode get mode;@IntFromJson() int get seats;
@BoolFromJson() bool get frontSeat;@IntFromJson() int get vehicleTypeId; TierRef? get tier; RidePoint get pickup; RidePoint get dropoff; GovernorateRef? get fromGovernorate; GovernorateRef? get toGovernorate;@NullableDateTimeIsoConverter() DateTime? get scheduledAt; RideOptions get options;@JsonKey(unknownEnumValue: PaymentMethod.unknown) PaymentMethod get paymentMethod;@JsonKey(unknownEnumValue: PaymentStatus.unknown) PaymentStatus get paymentStatus;@IntFromJson() int get priceTotal; List<PriceLine> get priceBreakdown; RouteInfo? get route;@IntFromJson() int get dispatchWave;@NullableDateTimeIsoConverter() DateTime? get waveStartedAt;@NullableDateTimeIsoConverter() DateTime? get expiresAt;@NullableDateTimeIsoConverter() DateTime? get acceptedAt;@NullableDateTimeIsoConverter() DateTime? get headingAt;@NullableDateTimeIsoConverter() DateTime? get arrivedAt;@NullableDateTimeIsoConverter() DateTime? get onboardAt;@NullableDateTimeIsoConverter() DateTime? get startedAt;@NullableDateTimeIsoConverter() DateTime? get completedAt;@NullableDateTimeIsoConverter() DateTime? get cancelledAt;@JsonKey(unknownEnumValue: ActorType.unknown) ActorType? get cancelledBy;@NullableIntFromJson() int? get cancelReasonId; String? get cancelNote; String? get notes;@NullableIntFromJson() int? get riderRating;@NullableIntFromJson() int? get captainRating;@IntFromJson() int get commissionAmount; CaptainRef? get captain; VehicleRef? get vehicle;@NullableIntFromJson() int? get captainTripId;
 RiderRef? get rider; CaptainLocation? get captainLocation; SeatTrip? get seatTrip; List<RideTimelineEntry> get timeline;@DateTimeIsoConverter() DateTime get createdAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RideCopyWith<Ride> get copyWith => _$RideCopyWithImpl<Ride>(this as Ride, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as Ride;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ride&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.seats, _this.seats) || other.seats == _this.seats)&&(identical(other.frontSeat, _this.frontSeat) || other.frontSeat == _this.frontSeat)&&(identical(other.vehicleTypeId, _this.vehicleTypeId) || other.vehicleTypeId == _this.vehicleTypeId)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.pickup, _this.pickup) || other.pickup == _this.pickup)&&(identical(other.dropoff, _this.dropoff) || other.dropoff == _this.dropoff)&&(identical(other.fromGovernorate, _this.fromGovernorate) || other.fromGovernorate == _this.fromGovernorate)&&(identical(other.toGovernorate, _this.toGovernorate) || other.toGovernorate == _this.toGovernorate)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.options, _this.options) || other.options == _this.options)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.priceTotal, _this.priceTotal) || other.priceTotal == _this.priceTotal)&&const DeepCollectionEquality().equals(other.priceBreakdown, _this.priceBreakdown)&&(identical(other.route, _this.route) || other.route == _this.route)&&(identical(other.dispatchWave, _this.dispatchWave) || other.dispatchWave == _this.dispatchWave)&&(identical(other.waveStartedAt, _this.waveStartedAt) || other.waveStartedAt == _this.waveStartedAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.acceptedAt, _this.acceptedAt) || other.acceptedAt == _this.acceptedAt)&&(identical(other.headingAt, _this.headingAt) || other.headingAt == _this.headingAt)&&(identical(other.arrivedAt, _this.arrivedAt) || other.arrivedAt == _this.arrivedAt)&&(identical(other.onboardAt, _this.onboardAt) || other.onboardAt == _this.onboardAt)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&(identical(other.cancelledAt, _this.cancelledAt) || other.cancelledAt == _this.cancelledAt)&&(identical(other.cancelledBy, _this.cancelledBy) || other.cancelledBy == _this.cancelledBy)&&(identical(other.cancelReasonId, _this.cancelReasonId) || other.cancelReasonId == _this.cancelReasonId)&&(identical(other.cancelNote, _this.cancelNote) || other.cancelNote == _this.cancelNote)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.riderRating, _this.riderRating) || other.riderRating == _this.riderRating)&&(identical(other.captainRating, _this.captainRating) || other.captainRating == _this.captainRating)&&(identical(other.commissionAmount, _this.commissionAmount) || other.commissionAmount == _this.commissionAmount)&&(identical(other.captain, _this.captain) || other.captain == _this.captain)&&(identical(other.vehicle, _this.vehicle) || other.vehicle == _this.vehicle)&&(identical(other.captainTripId, _this.captainTripId) || other.captainTripId == _this.captainTripId)&&(identical(other.rider, _this.rider) || other.rider == _this.rider)&&(identical(other.captainLocation, _this.captainLocation) || other.captainLocation == _this.captainLocation)&&(identical(other.seatTrip, _this.seatTrip) || other.seatTrip == _this.seatTrip)&&const DeepCollectionEquality().equals(other.timeline, _this.timeline)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Ride;
  return Object.hashAll([runtimeType,_this.id,_this.status,_this.mode,_this.seats,_this.frontSeat,_this.vehicleTypeId,_this.tier,_this.pickup,_this.dropoff,_this.fromGovernorate,_this.toGovernorate,_this.scheduledAt,_this.options,_this.paymentMethod,_this.paymentStatus,_this.priceTotal,const DeepCollectionEquality().hash(_this.priceBreakdown),_this.route,_this.dispatchWave,_this.waveStartedAt,_this.expiresAt,_this.acceptedAt,_this.headingAt,_this.arrivedAt,_this.onboardAt,_this.startedAt,_this.completedAt,_this.cancelledAt,_this.cancelledBy,_this.cancelReasonId,_this.cancelNote,_this.notes,_this.riderRating,_this.captainRating,_this.commissionAmount,_this.captain,_this.vehicle,_this.captainTripId,_this.rider,_this.captainLocation,_this.seatTrip,const DeepCollectionEquality().hash(_this.timeline),_this.createdAt]);
}

@override
String toString() {
  final _this = this as Ride;
  return 'Ride(id: ${_this.id}, status: ${_this.status}, mode: ${_this.mode}, seats: ${_this.seats}, frontSeat: ${_this.frontSeat}, vehicleTypeId: ${_this.vehicleTypeId}, tier: ${_this.tier}, pickup: ${_this.pickup}, dropoff: ${_this.dropoff}, fromGovernorate: ${_this.fromGovernorate}, toGovernorate: ${_this.toGovernorate}, scheduledAt: ${_this.scheduledAt}, options: ${_this.options}, paymentMethod: ${_this.paymentMethod}, paymentStatus: ${_this.paymentStatus}, priceTotal: ${_this.priceTotal}, priceBreakdown: ${_this.priceBreakdown}, route: ${_this.route}, dispatchWave: ${_this.dispatchWave}, waveStartedAt: ${_this.waveStartedAt}, expiresAt: ${_this.expiresAt}, acceptedAt: ${_this.acceptedAt}, headingAt: ${_this.headingAt}, arrivedAt: ${_this.arrivedAt}, onboardAt: ${_this.onboardAt}, startedAt: ${_this.startedAt}, completedAt: ${_this.completedAt}, cancelledAt: ${_this.cancelledAt}, cancelledBy: ${_this.cancelledBy}, cancelReasonId: ${_this.cancelReasonId}, cancelNote: ${_this.cancelNote}, notes: ${_this.notes}, riderRating: ${_this.riderRating}, captainRating: ${_this.captainRating}, commissionAmount: ${_this.commissionAmount}, captain: ${_this.captain}, vehicle: ${_this.vehicle}, captainTripId: ${_this.captainTripId}, rider: ${_this.rider}, captainLocation: ${_this.captainLocation}, seatTrip: ${_this.seatTrip}, timeline: ${_this.timeline}, createdAt: ${_this.createdAt})';
}
}

abstract mixin class $RideCopyWith<$Res>  {
  factory $RideCopyWith(Ride value, $Res Function(Ride) _then) = _$RideCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id,@JsonKey(unknownEnumValue: RideStatus.unknown) RideStatus status,@JsonKey(unknownEnumValue: RideMode.unknown) RideMode mode,@IntFromJson() int seats,@BoolFromJson() bool frontSeat,@IntFromJson() int vehicleTypeId, TierRef? tier, RidePoint pickup, RidePoint dropoff, GovernorateRef? fromGovernorate, GovernorateRef? toGovernorate,@NullableDateTimeIsoConverter() DateTime? scheduledAt, RideOptions options,@JsonKey(unknownEnumValue: PaymentMethod.unknown) PaymentMethod paymentMethod,@JsonKey(unknownEnumValue: PaymentStatus.unknown) PaymentStatus paymentStatus,@IntFromJson() int priceTotal, List<PriceLine> priceBreakdown, RouteInfo? route,@IntFromJson() int dispatchWave,@NullableDateTimeIsoConverter() DateTime? waveStartedAt,@NullableDateTimeIsoConverter() DateTime? expiresAt,@NullableDateTimeIsoConverter() DateTime? acceptedAt,@NullableDateTimeIsoConverter() DateTime? headingAt,@NullableDateTimeIsoConverter() DateTime? arrivedAt,@NullableDateTimeIsoConverter() DateTime? onboardAt,@NullableDateTimeIsoConverter() DateTime? startedAt,@NullableDateTimeIsoConverter() DateTime? completedAt,@NullableDateTimeIsoConverter() DateTime? cancelledAt,@JsonKey(unknownEnumValue: ActorType.unknown) ActorType? cancelledBy,@NullableIntFromJson() int? cancelReasonId, String? cancelNote, String? notes,@NullableIntFromJson() int? riderRating,@NullableIntFromJson() int? captainRating,@IntFromJson() int commissionAmount, CaptainRef? captain, VehicleRef? vehicle,@NullableIntFromJson() int? captainTripId, RiderRef? rider, CaptainLocation? captainLocation, SeatTrip? seatTrip, List<RideTimelineEntry> timeline,@DateTimeIsoConverter() DateTime createdAt
});

$TierRefCopyWith<$Res>? get tier;$RidePointCopyWith<$Res> get pickup;$RidePointCopyWith<$Res> get dropoff;$GovernorateRefCopyWith<$Res>? get fromGovernorate;$GovernorateRefCopyWith<$Res>? get toGovernorate;$RideOptionsCopyWith<$Res> get options;$RouteInfoCopyWith<$Res>? get route;$CaptainRefCopyWith<$Res>? get captain;$VehicleRefCopyWith<$Res>? get vehicle;$RiderRefCopyWith<$Res>? get rider;$CaptainLocationCopyWith<$Res>? get captainLocation;$SeatTripCopyWith<$Res>? get seatTrip;
}
class _$RideCopyWithImpl<$Res>
    implements $RideCopyWith<$Res> {
  _$RideCopyWithImpl(this._self, this._then);

  final Ride _self;
  final $Res Function(Ride) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? mode = null,Object? seats = null,Object? frontSeat = null,Object? vehicleTypeId = null,Object? tier = freezed,Object? pickup = null,Object? dropoff = null,Object? fromGovernorate = freezed,Object? toGovernorate = freezed,Object? scheduledAt = freezed,Object? options = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? priceTotal = null,Object? priceBreakdown = null,Object? route = freezed,Object? dispatchWave = null,Object? waveStartedAt = freezed,Object? expiresAt = freezed,Object? acceptedAt = freezed,Object? headingAt = freezed,Object? arrivedAt = freezed,Object? onboardAt = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? cancelledAt = freezed,Object? cancelledBy = freezed,Object? cancelReasonId = freezed,Object? cancelNote = freezed,Object? notes = freezed,Object? riderRating = freezed,Object? captainRating = freezed,Object? commissionAmount = null,Object? captain = freezed,Object? vehicle = freezed,Object? captainTripId = freezed,Object? rider = freezed,Object? captainLocation = freezed,Object? seatTrip = freezed,Object? timeline = null,Object? createdAt = null,}) {
  return _then(Ride(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RideStatus,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as RideMode,seats: null == seats ? _self.seats : seats // ignore: cast_nullable_to_non_nullable
as int,frontSeat: null == frontSeat ? _self.frontSeat : frontSeat // ignore: cast_nullable_to_non_nullable
as bool,vehicleTypeId: null == vehicleTypeId ? _self.vehicleTypeId : vehicleTypeId // ignore: cast_nullable_to_non_nullable
as int,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as TierRef?,pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as RidePoint,dropoff: null == dropoff ? _self.dropoff : dropoff // ignore: cast_nullable_to_non_nullable
as RidePoint,fromGovernorate: freezed == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,toGovernorate: freezed == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RideOptions,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus,priceTotal: null == priceTotal ? _self.priceTotal : priceTotal // ignore: cast_nullable_to_non_nullable
as int,priceBreakdown: null == priceBreakdown ? _self.priceBreakdown : priceBreakdown // ignore: cast_nullable_to_non_nullable
as List<PriceLine>,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as RouteInfo?,dispatchWave: null == dispatchWave ? _self.dispatchWave : dispatchWave // ignore: cast_nullable_to_non_nullable
as int,waveStartedAt: freezed == waveStartedAt ? _self.waveStartedAt : waveStartedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,headingAt: freezed == headingAt ? _self.headingAt : headingAt // ignore: cast_nullable_to_non_nullable
as DateTime?,arrivedAt: freezed == arrivedAt ? _self.arrivedAt : arrivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,onboardAt: freezed == onboardAt ? _self.onboardAt : onboardAt // ignore: cast_nullable_to_non_nullable
as DateTime?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledBy: freezed == cancelledBy ? _self.cancelledBy : cancelledBy // ignore: cast_nullable_to_non_nullable
as ActorType?,cancelReasonId: freezed == cancelReasonId ? _self.cancelReasonId : cancelReasonId // ignore: cast_nullable_to_non_nullable
as int?,cancelNote: freezed == cancelNote ? _self.cancelNote : cancelNote // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,riderRating: freezed == riderRating ? _self.riderRating : riderRating // ignore: cast_nullable_to_non_nullable
as int?,captainRating: freezed == captainRating ? _self.captainRating : captainRating // ignore: cast_nullable_to_non_nullable
as int?,commissionAmount: null == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int,captain: freezed == captain ? _self.captain : captain // ignore: cast_nullable_to_non_nullable
as CaptainRef?,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as VehicleRef?,captainTripId: freezed == captainTripId ? _self.captainTripId : captainTripId // ignore: cast_nullable_to_non_nullable
as int?,rider: freezed == rider ? _self.rider : rider // ignore: cast_nullable_to_non_nullable
as RiderRef?,captainLocation: freezed == captainLocation ? _self.captainLocation : captainLocation // ignore: cast_nullable_to_non_nullable
as CaptainLocation?,seatTrip: freezed == seatTrip ? _self.seatTrip : seatTrip // ignore: cast_nullable_to_non_nullable
as SeatTrip?,timeline: null == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as List<RideTimelineEntry>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
@override
@pragma('vm:prefer-inline')
$TierRefCopyWith<$Res>? get tier {
    if (_self.tier == null) {
    return null;
  }

  return $TierRefCopyWith<$Res>(_self.tier!, (value) {
    return _then(_self.copyWith(tier: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res> get pickup {
  return $RidePointCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res> get dropoff {
  return $RidePointCopyWith<$Res>(_self.dropoff, (value) {
    return _then(_self.copyWith(dropoff: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res>? get fromGovernorate {
    if (_self.fromGovernorate == null) {
    return null;
  }

  return $GovernorateRefCopyWith<$Res>(_self.fromGovernorate!, (value) {
    return _then(_self.copyWith(fromGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res>? get toGovernorate {
    if (_self.toGovernorate == null) {
    return null;
  }

  return $GovernorateRefCopyWith<$Res>(_self.toGovernorate!, (value) {
    return _then(_self.copyWith(toGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RideOptionsCopyWith<$Res> get options {
  return $RideOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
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
@override
@pragma('vm:prefer-inline')
$CaptainRefCopyWith<$Res>? get captain {
    if (_self.captain == null) {
    return null;
  }

  return $CaptainRefCopyWith<$Res>(_self.captain!, (value) {
    return _then(_self.copyWith(captain: value));
  });
}
@override
@pragma('vm:prefer-inline')
$VehicleRefCopyWith<$Res>? get vehicle {
    if (_self.vehicle == null) {
    return null;
  }

  return $VehicleRefCopyWith<$Res>(_self.vehicle!, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RiderRefCopyWith<$Res>? get rider {
    if (_self.rider == null) {
    return null;
  }

  return $RiderRefCopyWith<$Res>(_self.rider!, (value) {
    return _then(_self.copyWith(rider: value));
  });
}
@override
@pragma('vm:prefer-inline')
$CaptainLocationCopyWith<$Res>? get captainLocation {
    if (_self.captainLocation == null) {
    return null;
  }

  return $CaptainLocationCopyWith<$Res>(_self.captainLocation!, (value) {
    return _then(_self.copyWith(captainLocation: value));
  });
}
@override
@pragma('vm:prefer-inline')
$SeatTripCopyWith<$Res>? get seatTrip {
    if (_self.seatTrip == null) {
    return null;
  }

  return $SeatTripCopyWith<$Res>(_self.seatTrip!, (value) {
    return _then(_self.copyWith(seatTrip: value));
  });
}
}

extension RidePatterns on Ride {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Ride value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ride() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Ride value)  $default,){
final _that = this;
switch (_that) {
case _Ride():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Ride value)?  $default,){
final _that = this;
switch (_that) {
case _Ride() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @JsonKey(unknownEnumValue: RideStatus.unknown)  RideStatus status, @JsonKey(unknownEnumValue: RideMode.unknown)  RideMode mode, @IntFromJson()  int seats, @BoolFromJson()  bool frontSeat, @IntFromJson()  int vehicleTypeId,  TierRef? tier,  RidePoint pickup,  RidePoint dropoff,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate, @NullableDateTimeIsoConverter()  DateTime? scheduledAt,  RideOptions options, @JsonKey(unknownEnumValue: PaymentMethod.unknown)  PaymentMethod paymentMethod, @JsonKey(unknownEnumValue: PaymentStatus.unknown)  PaymentStatus paymentStatus, @IntFromJson()  int priceTotal,  List<PriceLine> priceBreakdown,  RouteInfo? route, @IntFromJson()  int dispatchWave, @NullableDateTimeIsoConverter()  DateTime? waveStartedAt, @NullableDateTimeIsoConverter()  DateTime? expiresAt, @NullableDateTimeIsoConverter()  DateTime? acceptedAt, @NullableDateTimeIsoConverter()  DateTime? headingAt, @NullableDateTimeIsoConverter()  DateTime? arrivedAt, @NullableDateTimeIsoConverter()  DateTime? onboardAt, @NullableDateTimeIsoConverter()  DateTime? startedAt, @NullableDateTimeIsoConverter()  DateTime? completedAt, @NullableDateTimeIsoConverter()  DateTime? cancelledAt, @JsonKey(unknownEnumValue: ActorType.unknown)  ActorType? cancelledBy, @NullableIntFromJson()  int? cancelReasonId,  String? cancelNote,  String? notes, @NullableIntFromJson()  int? riderRating, @NullableIntFromJson()  int? captainRating, @IntFromJson()  int commissionAmount,  CaptainRef? captain,  VehicleRef? vehicle, @NullableIntFromJson()  int? captainTripId,  RiderRef? rider,  CaptainLocation? captainLocation,  SeatTrip? seatTrip,  List<RideTimelineEntry> timeline, @DateTimeIsoConverter()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ride() when $default != null:
return $default(_that.id,_that.status,_that.mode,_that.seats,_that.frontSeat,_that.vehicleTypeId,_that.tier,_that.pickup,_that.dropoff,_that.fromGovernorate,_that.toGovernorate,_that.scheduledAt,_that.options,_that.paymentMethod,_that.paymentStatus,_that.priceTotal,_that.priceBreakdown,_that.route,_that.dispatchWave,_that.waveStartedAt,_that.expiresAt,_that.acceptedAt,_that.headingAt,_that.arrivedAt,_that.onboardAt,_that.startedAt,_that.completedAt,_that.cancelledAt,_that.cancelledBy,_that.cancelReasonId,_that.cancelNote,_that.notes,_that.riderRating,_that.captainRating,_that.commissionAmount,_that.captain,_that.vehicle,_that.captainTripId,_that.rider,_that.captainLocation,_that.seatTrip,_that.timeline,_that.createdAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id, @JsonKey(unknownEnumValue: RideStatus.unknown)  RideStatus status, @JsonKey(unknownEnumValue: RideMode.unknown)  RideMode mode, @IntFromJson()  int seats, @BoolFromJson()  bool frontSeat, @IntFromJson()  int vehicleTypeId,  TierRef? tier,  RidePoint pickup,  RidePoint dropoff,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate, @NullableDateTimeIsoConverter()  DateTime? scheduledAt,  RideOptions options, @JsonKey(unknownEnumValue: PaymentMethod.unknown)  PaymentMethod paymentMethod, @JsonKey(unknownEnumValue: PaymentStatus.unknown)  PaymentStatus paymentStatus, @IntFromJson()  int priceTotal,  List<PriceLine> priceBreakdown,  RouteInfo? route, @IntFromJson()  int dispatchWave, @NullableDateTimeIsoConverter()  DateTime? waveStartedAt, @NullableDateTimeIsoConverter()  DateTime? expiresAt, @NullableDateTimeIsoConverter()  DateTime? acceptedAt, @NullableDateTimeIsoConverter()  DateTime? headingAt, @NullableDateTimeIsoConverter()  DateTime? arrivedAt, @NullableDateTimeIsoConverter()  DateTime? onboardAt, @NullableDateTimeIsoConverter()  DateTime? startedAt, @NullableDateTimeIsoConverter()  DateTime? completedAt, @NullableDateTimeIsoConverter()  DateTime? cancelledAt, @JsonKey(unknownEnumValue: ActorType.unknown)  ActorType? cancelledBy, @NullableIntFromJson()  int? cancelReasonId,  String? cancelNote,  String? notes, @NullableIntFromJson()  int? riderRating, @NullableIntFromJson()  int? captainRating, @IntFromJson()  int commissionAmount,  CaptainRef? captain,  VehicleRef? vehicle, @NullableIntFromJson()  int? captainTripId,  RiderRef? rider,  CaptainLocation? captainLocation,  SeatTrip? seatTrip,  List<RideTimelineEntry> timeline, @DateTimeIsoConverter()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _Ride():
return $default(_that.id,_that.status,_that.mode,_that.seats,_that.frontSeat,_that.vehicleTypeId,_that.tier,_that.pickup,_that.dropoff,_that.fromGovernorate,_that.toGovernorate,_that.scheduledAt,_that.options,_that.paymentMethod,_that.paymentStatus,_that.priceTotal,_that.priceBreakdown,_that.route,_that.dispatchWave,_that.waveStartedAt,_that.expiresAt,_that.acceptedAt,_that.headingAt,_that.arrivedAt,_that.onboardAt,_that.startedAt,_that.completedAt,_that.cancelledAt,_that.cancelledBy,_that.cancelReasonId,_that.cancelNote,_that.notes,_that.riderRating,_that.captainRating,_that.commissionAmount,_that.captain,_that.vehicle,_that.captainTripId,_that.rider,_that.captainLocation,_that.seatTrip,_that.timeline,_that.createdAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id, @JsonKey(unknownEnumValue: RideStatus.unknown)  RideStatus status, @JsonKey(unknownEnumValue: RideMode.unknown)  RideMode mode, @IntFromJson()  int seats, @BoolFromJson()  bool frontSeat, @IntFromJson()  int vehicleTypeId,  TierRef? tier,  RidePoint pickup,  RidePoint dropoff,  GovernorateRef? fromGovernorate,  GovernorateRef? toGovernorate, @NullableDateTimeIsoConverter()  DateTime? scheduledAt,  RideOptions options, @JsonKey(unknownEnumValue: PaymentMethod.unknown)  PaymentMethod paymentMethod, @JsonKey(unknownEnumValue: PaymentStatus.unknown)  PaymentStatus paymentStatus, @IntFromJson()  int priceTotal,  List<PriceLine> priceBreakdown,  RouteInfo? route, @IntFromJson()  int dispatchWave, @NullableDateTimeIsoConverter()  DateTime? waveStartedAt, @NullableDateTimeIsoConverter()  DateTime? expiresAt, @NullableDateTimeIsoConverter()  DateTime? acceptedAt, @NullableDateTimeIsoConverter()  DateTime? headingAt, @NullableDateTimeIsoConverter()  DateTime? arrivedAt, @NullableDateTimeIsoConverter()  DateTime? onboardAt, @NullableDateTimeIsoConverter()  DateTime? startedAt, @NullableDateTimeIsoConverter()  DateTime? completedAt, @NullableDateTimeIsoConverter()  DateTime? cancelledAt, @JsonKey(unknownEnumValue: ActorType.unknown)  ActorType? cancelledBy, @NullableIntFromJson()  int? cancelReasonId,  String? cancelNote,  String? notes, @NullableIntFromJson()  int? riderRating, @NullableIntFromJson()  int? captainRating, @IntFromJson()  int commissionAmount,  CaptainRef? captain,  VehicleRef? vehicle, @NullableIntFromJson()  int? captainTripId,  RiderRef? rider,  CaptainLocation? captainLocation,  SeatTrip? seatTrip,  List<RideTimelineEntry> timeline, @DateTimeIsoConverter()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Ride() when $default != null:
return $default(_that.id,_that.status,_that.mode,_that.seats,_that.frontSeat,_that.vehicleTypeId,_that.tier,_that.pickup,_that.dropoff,_that.fromGovernorate,_that.toGovernorate,_that.scheduledAt,_that.options,_that.paymentMethod,_that.paymentStatus,_that.priceTotal,_that.priceBreakdown,_that.route,_that.dispatchWave,_that.waveStartedAt,_that.expiresAt,_that.acceptedAt,_that.headingAt,_that.arrivedAt,_that.onboardAt,_that.startedAt,_that.completedAt,_that.cancelledAt,_that.cancelledBy,_that.cancelReasonId,_that.cancelNote,_that.notes,_that.riderRating,_that.captainRating,_that.commissionAmount,_that.captain,_that.vehicle,_that.captainTripId,_that.rider,_that.captainLocation,_that.seatTrip,_that.timeline,_that.createdAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _Ride extends Ride {
  const _Ride({@IntFromJson() required this.id, @JsonKey(unknownEnumValue: RideStatus.unknown) required this.status, @JsonKey(unknownEnumValue: RideMode.unknown) this.mode = RideMode.fullCar, @IntFromJson() this.seats = 1, @BoolFromJson() this.frontSeat = false, @IntFromJson() required this.vehicleTypeId, this.tier, required this.pickup, required this.dropoff, this.fromGovernorate, this.toGovernorate, @NullableDateTimeIsoConverter() this.scheduledAt, this.options = const RideOptions(), @JsonKey(unknownEnumValue: PaymentMethod.unknown) this.paymentMethod = PaymentMethod.cash, @JsonKey(unknownEnumValue: PaymentStatus.unknown) this.paymentStatus = PaymentStatus.pending, @IntFromJson() required this.priceTotal,  List<PriceLine> priceBreakdown = const <PriceLine>[], this.route, @IntFromJson() this.dispatchWave = 0, @NullableDateTimeIsoConverter() this.waveStartedAt, @NullableDateTimeIsoConverter() this.expiresAt, @NullableDateTimeIsoConverter() this.acceptedAt, @NullableDateTimeIsoConverter() this.headingAt, @NullableDateTimeIsoConverter() this.arrivedAt, @NullableDateTimeIsoConverter() this.onboardAt, @NullableDateTimeIsoConverter() this.startedAt, @NullableDateTimeIsoConverter() this.completedAt, @NullableDateTimeIsoConverter() this.cancelledAt, @JsonKey(unknownEnumValue: ActorType.unknown) this.cancelledBy, @NullableIntFromJson() this.cancelReasonId, this.cancelNote, this.notes, @NullableIntFromJson() this.riderRating, @NullableIntFromJson() this.captainRating, @IntFromJson() this.commissionAmount = 0, this.captain, this.vehicle, @NullableIntFromJson() this.captainTripId, this.rider, this.captainLocation, this.seatTrip,  List<RideTimelineEntry> timeline = const <RideTimelineEntry>[], @DateTimeIsoConverter() required this.createdAt}): _priceBreakdown = priceBreakdown,_timeline = timeline,super._();
  factory _Ride.fromJson(Map<String, dynamic> json) => _$RideFromJson(json);

@override@IntFromJson() final  int id;
@override@JsonKey(unknownEnumValue: RideStatus.unknown) final  RideStatus status;
@override@JsonKey(unknownEnumValue: RideMode.unknown) final  RideMode mode;
@override@JsonKey()@IntFromJson() final  int seats;
@override@JsonKey()@BoolFromJson() final  bool frontSeat;
@override@IntFromJson() final  int vehicleTypeId;
@override final  TierRef? tier;
@override final  RidePoint pickup;
@override final  RidePoint dropoff;
@override final  GovernorateRef? fromGovernorate;
@override final  GovernorateRef? toGovernorate;
@override@NullableDateTimeIsoConverter() final  DateTime? scheduledAt;
@override@JsonKey() final  RideOptions options;
@override@JsonKey(unknownEnumValue: PaymentMethod.unknown) final  PaymentMethod paymentMethod;
@override@JsonKey(unknownEnumValue: PaymentStatus.unknown) final  PaymentStatus paymentStatus;
@override@IntFromJson() final  int priceTotal;
 final  List<PriceLine> _priceBreakdown;
@override@JsonKey() List<PriceLine> get priceBreakdown {
  if (_priceBreakdown is EqualUnmodifiableListView) return _priceBreakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_priceBreakdown);
}

@override final  RouteInfo? route;
@override@JsonKey()@IntFromJson() final  int dispatchWave;
@override@NullableDateTimeIsoConverter() final  DateTime? waveStartedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? expiresAt;
@override@NullableDateTimeIsoConverter() final  DateTime? acceptedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? headingAt;
@override@NullableDateTimeIsoConverter() final  DateTime? arrivedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? onboardAt;
@override@NullableDateTimeIsoConverter() final  DateTime? startedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? completedAt;
@override@NullableDateTimeIsoConverter() final  DateTime? cancelledAt;
@override@JsonKey(unknownEnumValue: ActorType.unknown) final  ActorType? cancelledBy;
@override@NullableIntFromJson() final  int? cancelReasonId;
@override final  String? cancelNote;
@override final  String? notes;
@override@NullableIntFromJson() final  int? riderRating;
@override@NullableIntFromJson() final  int? captainRating;
@override@JsonKey()@IntFromJson() final  int commissionAmount;
@override final  CaptainRef? captain;
@override final  VehicleRef? vehicle;
@override@NullableIntFromJson() final  int? captainTripId;
@override final  RiderRef? rider;
@override final  CaptainLocation? captainLocation;
@override final  SeatTrip? seatTrip;
 final  List<RideTimelineEntry> _timeline;
@override@JsonKey() List<RideTimelineEntry> get timeline {
  if (_timeline is EqualUnmodifiableListView) return _timeline;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timeline);
}

@override@DateTimeIsoConverter() final  DateTime createdAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RideCopyWith<_Ride> get copyWith => __$RideCopyWithImpl<_Ride>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RideToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ride&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.seats, seats) || other.seats == seats)&&(identical(other.frontSeat, frontSeat) || other.frontSeat == frontSeat)&&(identical(other.vehicleTypeId, vehicleTypeId) || other.vehicleTypeId == vehicleTypeId)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.pickup, pickup) || other.pickup == pickup)&&(identical(other.dropoff, dropoff) || other.dropoff == dropoff)&&(identical(other.fromGovernorate, fromGovernorate) || other.fromGovernorate == fromGovernorate)&&(identical(other.toGovernorate, toGovernorate) || other.toGovernorate == toGovernorate)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.options, options) || other.options == options)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.priceTotal, priceTotal) || other.priceTotal == priceTotal)&&const DeepCollectionEquality().equals(other.priceBreakdown, _priceBreakdown)&&(identical(other.route, route) || other.route == route)&&(identical(other.dispatchWave, dispatchWave) || other.dispatchWave == dispatchWave)&&(identical(other.waveStartedAt, waveStartedAt) || other.waveStartedAt == waveStartedAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.acceptedAt, acceptedAt) || other.acceptedAt == acceptedAt)&&(identical(other.headingAt, headingAt) || other.headingAt == headingAt)&&(identical(other.arrivedAt, arrivedAt) || other.arrivedAt == arrivedAt)&&(identical(other.onboardAt, onboardAt) || other.onboardAt == onboardAt)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.cancelledBy, cancelledBy) || other.cancelledBy == cancelledBy)&&(identical(other.cancelReasonId, cancelReasonId) || other.cancelReasonId == cancelReasonId)&&(identical(other.cancelNote, cancelNote) || other.cancelNote == cancelNote)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.riderRating, riderRating) || other.riderRating == riderRating)&&(identical(other.captainRating, captainRating) || other.captainRating == captainRating)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.captain, captain) || other.captain == captain)&&(identical(other.vehicle, vehicle) || other.vehicle == vehicle)&&(identical(other.captainTripId, captainTripId) || other.captainTripId == captainTripId)&&(identical(other.rider, rider) || other.rider == rider)&&(identical(other.captainLocation, captainLocation) || other.captainLocation == captainLocation)&&(identical(other.seatTrip, seatTrip) || other.seatTrip == seatTrip)&&const DeepCollectionEquality().equals(other.timeline, _timeline)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,status,mode,seats,frontSeat,vehicleTypeId,tier,pickup,dropoff,fromGovernorate,toGovernorate,scheduledAt,options,paymentMethod,paymentStatus,priceTotal,const DeepCollectionEquality().hash(_priceBreakdown),route,dispatchWave,waveStartedAt,expiresAt,acceptedAt,headingAt,arrivedAt,onboardAt,startedAt,completedAt,cancelledAt,cancelledBy,cancelReasonId,cancelNote,notes,riderRating,captainRating,commissionAmount,captain,vehicle,captainTripId,rider,captainLocation,seatTrip,const DeepCollectionEquality().hash(_timeline),createdAt]);
}

@override
String toString() {
    return 'Ride(id: $id, status: $status, mode: $mode, seats: $seats, frontSeat: $frontSeat, vehicleTypeId: $vehicleTypeId, tier: $tier, pickup: $pickup, dropoff: $dropoff, fromGovernorate: $fromGovernorate, toGovernorate: $toGovernorate, scheduledAt: $scheduledAt, options: $options, paymentMethod: $paymentMethod, paymentStatus: $paymentStatus, priceTotal: $priceTotal, priceBreakdown: $priceBreakdown, route: $route, dispatchWave: $dispatchWave, waveStartedAt: $waveStartedAt, expiresAt: $expiresAt, acceptedAt: $acceptedAt, headingAt: $headingAt, arrivedAt: $arrivedAt, onboardAt: $onboardAt, startedAt: $startedAt, completedAt: $completedAt, cancelledAt: $cancelledAt, cancelledBy: $cancelledBy, cancelReasonId: $cancelReasonId, cancelNote: $cancelNote, notes: $notes, riderRating: $riderRating, captainRating: $captainRating, commissionAmount: $commissionAmount, captain: $captain, vehicle: $vehicle, captainTripId: $captainTripId, rider: $rider, captainLocation: $captainLocation, seatTrip: $seatTrip, timeline: $timeline, createdAt: $createdAt)';
}
}

abstract mixin class _$RideCopyWith<$Res> implements $RideCopyWith<$Res> {
  factory _$RideCopyWith(_Ride value, $Res Function(_Ride) _then) = __$RideCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id,@JsonKey(unknownEnumValue: RideStatus.unknown) RideStatus status,@JsonKey(unknownEnumValue: RideMode.unknown) RideMode mode,@IntFromJson() int seats,@BoolFromJson() bool frontSeat,@IntFromJson() int vehicleTypeId, TierRef? tier, RidePoint pickup, RidePoint dropoff, GovernorateRef? fromGovernorate, GovernorateRef? toGovernorate,@NullableDateTimeIsoConverter() DateTime? scheduledAt, RideOptions options,@JsonKey(unknownEnumValue: PaymentMethod.unknown) PaymentMethod paymentMethod,@JsonKey(unknownEnumValue: PaymentStatus.unknown) PaymentStatus paymentStatus,@IntFromJson() int priceTotal, List<PriceLine> priceBreakdown, RouteInfo? route,@IntFromJson() int dispatchWave,@NullableDateTimeIsoConverter() DateTime? waveStartedAt,@NullableDateTimeIsoConverter() DateTime? expiresAt,@NullableDateTimeIsoConverter() DateTime? acceptedAt,@NullableDateTimeIsoConverter() DateTime? headingAt,@NullableDateTimeIsoConverter() DateTime? arrivedAt,@NullableDateTimeIsoConverter() DateTime? onboardAt,@NullableDateTimeIsoConverter() DateTime? startedAt,@NullableDateTimeIsoConverter() DateTime? completedAt,@NullableDateTimeIsoConverter() DateTime? cancelledAt,@JsonKey(unknownEnumValue: ActorType.unknown) ActorType? cancelledBy,@NullableIntFromJson() int? cancelReasonId, String? cancelNote, String? notes,@NullableIntFromJson() int? riderRating,@NullableIntFromJson() int? captainRating,@IntFromJson() int commissionAmount, CaptainRef? captain, VehicleRef? vehicle,@NullableIntFromJson() int? captainTripId, RiderRef? rider, CaptainLocation? captainLocation, SeatTrip? seatTrip, List<RideTimelineEntry> timeline,@DateTimeIsoConverter() DateTime createdAt
});

@override $TierRefCopyWith<$Res>? get tier;@override $RidePointCopyWith<$Res> get pickup;@override $RidePointCopyWith<$Res> get dropoff;@override $GovernorateRefCopyWith<$Res>? get fromGovernorate;@override $GovernorateRefCopyWith<$Res>? get toGovernorate;@override $RideOptionsCopyWith<$Res> get options;@override $RouteInfoCopyWith<$Res>? get route;@override $CaptainRefCopyWith<$Res>? get captain;@override $VehicleRefCopyWith<$Res>? get vehicle;@override $RiderRefCopyWith<$Res>? get rider;@override $CaptainLocationCopyWith<$Res>? get captainLocation;@override $SeatTripCopyWith<$Res>? get seatTrip;
}
class __$RideCopyWithImpl<$Res>
    implements _$RideCopyWith<$Res> {
  __$RideCopyWithImpl(this._self, this._then);

  final _Ride _self;
  final $Res Function(_Ride) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? mode = null,Object? seats = null,Object? frontSeat = null,Object? vehicleTypeId = null,Object? tier = freezed,Object? pickup = null,Object? dropoff = null,Object? fromGovernorate = freezed,Object? toGovernorate = freezed,Object? scheduledAt = freezed,Object? options = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? priceTotal = null,Object? priceBreakdown = null,Object? route = freezed,Object? dispatchWave = null,Object? waveStartedAt = freezed,Object? expiresAt = freezed,Object? acceptedAt = freezed,Object? headingAt = freezed,Object? arrivedAt = freezed,Object? onboardAt = freezed,Object? startedAt = freezed,Object? completedAt = freezed,Object? cancelledAt = freezed,Object? cancelledBy = freezed,Object? cancelReasonId = freezed,Object? cancelNote = freezed,Object? notes = freezed,Object? riderRating = freezed,Object? captainRating = freezed,Object? commissionAmount = null,Object? captain = freezed,Object? vehicle = freezed,Object? captainTripId = freezed,Object? rider = freezed,Object? captainLocation = freezed,Object? seatTrip = freezed,Object? timeline = null,Object? createdAt = null,}) {
  return _then(_Ride(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RideStatus,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as RideMode,seats: null == seats ? _self.seats : seats // ignore: cast_nullable_to_non_nullable
as int,frontSeat: null == frontSeat ? _self.frontSeat : frontSeat // ignore: cast_nullable_to_non_nullable
as bool,vehicleTypeId: null == vehicleTypeId ? _self.vehicleTypeId : vehicleTypeId // ignore: cast_nullable_to_non_nullable
as int,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as TierRef?,pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as RidePoint,dropoff: null == dropoff ? _self.dropoff : dropoff // ignore: cast_nullable_to_non_nullable
as RidePoint,fromGovernorate: freezed == fromGovernorate ? _self.fromGovernorate : fromGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,toGovernorate: freezed == toGovernorate ? _self.toGovernorate : toGovernorate // ignore: cast_nullable_to_non_nullable
as GovernorateRef?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as RideOptions,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus,priceTotal: null == priceTotal ? _self.priceTotal : priceTotal // ignore: cast_nullable_to_non_nullable
as int,priceBreakdown: null == priceBreakdown ? _self._priceBreakdown : priceBreakdown // ignore: cast_nullable_to_non_nullable
as List<PriceLine>,route: freezed == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as RouteInfo?,dispatchWave: null == dispatchWave ? _self.dispatchWave : dispatchWave // ignore: cast_nullable_to_non_nullable
as int,waveStartedAt: freezed == waveStartedAt ? _self.waveStartedAt : waveStartedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,headingAt: freezed == headingAt ? _self.headingAt : headingAt // ignore: cast_nullable_to_non_nullable
as DateTime?,arrivedAt: freezed == arrivedAt ? _self.arrivedAt : arrivedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,onboardAt: freezed == onboardAt ? _self.onboardAt : onboardAt // ignore: cast_nullable_to_non_nullable
as DateTime?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledBy: freezed == cancelledBy ? _self.cancelledBy : cancelledBy // ignore: cast_nullable_to_non_nullable
as ActorType?,cancelReasonId: freezed == cancelReasonId ? _self.cancelReasonId : cancelReasonId // ignore: cast_nullable_to_non_nullable
as int?,cancelNote: freezed == cancelNote ? _self.cancelNote : cancelNote // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,riderRating: freezed == riderRating ? _self.riderRating : riderRating // ignore: cast_nullable_to_non_nullable
as int?,captainRating: freezed == captainRating ? _self.captainRating : captainRating // ignore: cast_nullable_to_non_nullable
as int?,commissionAmount: null == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int,captain: freezed == captain ? _self.captain : captain // ignore: cast_nullable_to_non_nullable
as CaptainRef?,vehicle: freezed == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as VehicleRef?,captainTripId: freezed == captainTripId ? _self.captainTripId : captainTripId // ignore: cast_nullable_to_non_nullable
as int?,rider: freezed == rider ? _self.rider : rider // ignore: cast_nullable_to_non_nullable
as RiderRef?,captainLocation: freezed == captainLocation ? _self.captainLocation : captainLocation // ignore: cast_nullable_to_non_nullable
as CaptainLocation?,seatTrip: freezed == seatTrip ? _self.seatTrip : seatTrip // ignore: cast_nullable_to_non_nullable
as SeatTrip?,timeline: null == timeline ? _self._timeline : timeline // ignore: cast_nullable_to_non_nullable
as List<RideTimelineEntry>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

@override
@pragma('vm:prefer-inline')
$TierRefCopyWith<$Res>? get tier {
    if (_self.tier == null) {
    return null;
  }

  return $TierRefCopyWith<$Res>(_self.tier!, (value) {
    return _then(_self.copyWith(tier: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res> get pickup {
  return $RidePointCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RidePointCopyWith<$Res> get dropoff {
  return $RidePointCopyWith<$Res>(_self.dropoff, (value) {
    return _then(_self.copyWith(dropoff: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res>? get fromGovernorate {
    if (_self.fromGovernorate == null) {
    return null;
  }

  return $GovernorateRefCopyWith<$Res>(_self.fromGovernorate!, (value) {
    return _then(_self.copyWith(fromGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$GovernorateRefCopyWith<$Res>? get toGovernorate {
    if (_self.toGovernorate == null) {
    return null;
  }

  return $GovernorateRefCopyWith<$Res>(_self.toGovernorate!, (value) {
    return _then(_self.copyWith(toGovernorate: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RideOptionsCopyWith<$Res> get options {
  return $RideOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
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
@override
@pragma('vm:prefer-inline')
$CaptainRefCopyWith<$Res>? get captain {
    if (_self.captain == null) {
    return null;
  }

  return $CaptainRefCopyWith<$Res>(_self.captain!, (value) {
    return _then(_self.copyWith(captain: value));
  });
}
@override
@pragma('vm:prefer-inline')
$VehicleRefCopyWith<$Res>? get vehicle {
    if (_self.vehicle == null) {
    return null;
  }

  return $VehicleRefCopyWith<$Res>(_self.vehicle!, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}
@override
@pragma('vm:prefer-inline')
$RiderRefCopyWith<$Res>? get rider {
    if (_self.rider == null) {
    return null;
  }

  return $RiderRefCopyWith<$Res>(_self.rider!, (value) {
    return _then(_self.copyWith(rider: value));
  });
}
@override
@pragma('vm:prefer-inline')
$CaptainLocationCopyWith<$Res>? get captainLocation {
    if (_self.captainLocation == null) {
    return null;
  }

  return $CaptainLocationCopyWith<$Res>(_self.captainLocation!, (value) {
    return _then(_self.copyWith(captainLocation: value));
  });
}
@override
@pragma('vm:prefer-inline')
$SeatTripCopyWith<$Res>? get seatTrip {
    if (_self.seatTrip == null) {
    return null;
  }

  return $SeatTripCopyWith<$Res>(_self.seatTrip!, (value) {
    return _then(_self.copyWith(seatTrip: value));
  });
}
}

// dart format on
