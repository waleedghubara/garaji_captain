// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$Banner {
@IntFromJson() int get id; String? get title; String get imageUrl; String? get linkUrl;@IntFromJson() int get displayOrder;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BannerCopyWith<Banner> get copyWith => _$BannerCopyWithImpl<Banner>(this as Banner, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as Banner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Banner&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.linkUrl, _this.linkUrl) || other.linkUrl == _this.linkUrl)&&(identical(other.displayOrder, _this.displayOrder) || other.displayOrder == _this.displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Banner;
  return Object.hash(runtimeType,_this.id,_this.title,_this.imageUrl,_this.linkUrl,_this.displayOrder);
}

@override
String toString() {
  final _this = this as Banner;
  return 'Banner(id: ${_this.id}, title: ${_this.title}, imageUrl: ${_this.imageUrl}, linkUrl: ${_this.linkUrl}, displayOrder: ${_this.displayOrder})';
}
}

abstract mixin class $BannerCopyWith<$Res>  {
  factory $BannerCopyWith(Banner value, $Res Function(Banner) _then) = _$BannerCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String? title, String imageUrl, String? linkUrl,@IntFromJson() int displayOrder
});
}
class _$BannerCopyWithImpl<$Res>
    implements $BannerCopyWith<$Res> {
  _$BannerCopyWithImpl(this._self, this._then);

  final Banner _self;
  final $Res Function(Banner) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = freezed,Object? imageUrl = null,Object? linkUrl = freezed,Object? displayOrder = null,}) {
  return _then(Banner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,linkUrl: freezed == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

extension BannerPatterns on Banner {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Banner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Banner() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Banner value)  $default,){
final _that = this;
switch (_that) {
case _Banner():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Banner value)?  $default,){
final _that = this;
switch (_that) {
case _Banner() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String? title,  String imageUrl,  String? linkUrl, @IntFromJson()  int displayOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Banner() when $default != null:
return $default(_that.id,_that.title,_that.imageUrl,_that.linkUrl,_that.displayOrder);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String? title,  String imageUrl,  String? linkUrl, @IntFromJson()  int displayOrder)  $default,) {final _that = this;
switch (_that) {
case _Banner():
return $default(_that.id,_that.title,_that.imageUrl,_that.linkUrl,_that.displayOrder);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String? title,  String imageUrl,  String? linkUrl, @IntFromJson()  int displayOrder)?  $default,) {final _that = this;
switch (_that) {
case _Banner() when $default != null:
return $default(_that.id,_that.title,_that.imageUrl,_that.linkUrl,_that.displayOrder);case _:
  return null;
}
}
}

@JsonSerializable()

class _Banner implements Banner {
  const _Banner({@IntFromJson() required this.id, this.title, required this.imageUrl, this.linkUrl, @IntFromJson() this.displayOrder = 0});
  factory _Banner.fromJson(Map<String, dynamic> json) => _$BannerFromJson(json);

@override@IntFromJson() final  int id;
@override final  String? title;
@override final  String imageUrl;
@override final  String? linkUrl;
@override@JsonKey()@IntFromJson() final  int displayOrder;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BannerCopyWith<_Banner> get copyWith => __$BannerCopyWithImpl<_Banner>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BannerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Banner&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.linkUrl, linkUrl) || other.linkUrl == linkUrl)&&(identical(other.displayOrder, displayOrder) || other.displayOrder == displayOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,imageUrl,linkUrl,displayOrder);
}

@override
String toString() {
    return 'Banner(id: $id, title: $title, imageUrl: $imageUrl, linkUrl: $linkUrl, displayOrder: $displayOrder)';
}
}

abstract mixin class _$BannerCopyWith<$Res> implements $BannerCopyWith<$Res> {
  factory _$BannerCopyWith(_Banner value, $Res Function(_Banner) _then) = __$BannerCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String? title, String imageUrl, String? linkUrl,@IntFromJson() int displayOrder
});
}
class __$BannerCopyWithImpl<$Res>
    implements _$BannerCopyWith<$Res> {
  __$BannerCopyWithImpl(this._self, this._then);

  final _Banner _self;
  final $Res Function(_Banner) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = freezed,Object? imageUrl = null,Object? linkUrl = freezed,Object? displayOrder = null,}) {
  return _then(_Banner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,linkUrl: freezed == linkUrl ? _self.linkUrl : linkUrl // ignore: cast_nullable_to_non_nullable
as String?,displayOrder: null == displayOrder ? _self.displayOrder : displayOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
}

mixin _$ContentPage {
 String get slug; String get title; String get contentHtml;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContentPageCopyWith<ContentPage> get copyWith => _$ContentPageCopyWithImpl<ContentPage>(this as ContentPage, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as ContentPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentPage&&(identical(other.slug, _this.slug) || other.slug == _this.slug)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.contentHtml, _this.contentHtml) || other.contentHtml == _this.contentHtml));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContentPage;
  return Object.hash(runtimeType,_this.slug,_this.title,_this.contentHtml);
}

@override
String toString() {
  final _this = this as ContentPage;
  return 'ContentPage(slug: ${_this.slug}, title: ${_this.title}, contentHtml: ${_this.contentHtml})';
}
}

abstract mixin class $ContentPageCopyWith<$Res>  {
  factory $ContentPageCopyWith(ContentPage value, $Res Function(ContentPage) _then) = _$ContentPageCopyWithImpl;
@useResult
$Res call({
 String slug, String title, String contentHtml
});
}
class _$ContentPageCopyWithImpl<$Res>
    implements $ContentPageCopyWith<$Res> {
  _$ContentPageCopyWithImpl(this._self, this._then);

  final ContentPage _self;
  final $Res Function(ContentPage) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? title = null,Object? contentHtml = null,}) {
  return _then(ContentPage(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,contentHtml: null == contentHtml ? _self.contentHtml : contentHtml // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

extension ContentPagePatterns on ContentPage {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContentPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContentPage() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContentPage value)  $default,){
final _that = this;
switch (_that) {
case _ContentPage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContentPage value)?  $default,){
final _that = this;
switch (_that) {
case _ContentPage() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String title,  String contentHtml)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContentPage() when $default != null:
return $default(_that.slug,_that.title,_that.contentHtml);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String title,  String contentHtml)  $default,) {final _that = this;
switch (_that) {
case _ContentPage():
return $default(_that.slug,_that.title,_that.contentHtml);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String title,  String contentHtml)?  $default,) {final _that = this;
switch (_that) {
case _ContentPage() when $default != null:
return $default(_that.slug,_that.title,_that.contentHtml);case _:
  return null;
}
}
}

@JsonSerializable()

class _ContentPage implements ContentPage {
  const _ContentPage({required this.slug, required this.title, this.contentHtml = ''});
  factory _ContentPage.fromJson(Map<String, dynamic> json) => _$ContentPageFromJson(json);

@override final  String slug;
@override final  String title;
@override@JsonKey() final  String contentHtml;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContentPageCopyWith<_ContentPage> get copyWith => __$ContentPageCopyWithImpl<_ContentPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContentPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContentPage&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.contentHtml, contentHtml) || other.contentHtml == contentHtml));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slug,title,contentHtml);
}

@override
String toString() {
    return 'ContentPage(slug: $slug, title: $title, contentHtml: $contentHtml)';
}
}

abstract mixin class _$ContentPageCopyWith<$Res> implements $ContentPageCopyWith<$Res> {
  factory _$ContentPageCopyWith(_ContentPage value, $Res Function(_ContentPage) _then) = __$ContentPageCopyWithImpl;
@override @useResult
$Res call({
 String slug, String title, String contentHtml
});
}
class __$ContentPageCopyWithImpl<$Res>
    implements _$ContentPageCopyWith<$Res> {
  __$ContentPageCopyWithImpl(this._self, this._then);

  final _ContentPage _self;
  final $Res Function(_ContentPage) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? title = null,Object? contentHtml = null,}) {
  return _then(_ContentPage(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,contentHtml: null == contentHtml ? _self.contentHtml : contentHtml // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

mixin _$CancellationReason {
@IntFromJson() int get id; String get textAr;@JsonKey(name: 'for') String get audience;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancellationReasonCopyWith<CancellationReason> get copyWith => _$CancellationReasonCopyWithImpl<CancellationReason>(this as CancellationReason, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as CancellationReason;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancellationReason&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.textAr, _this.textAr) || other.textAr == _this.textAr)&&(identical(other.audience, _this.audience) || other.audience == _this.audience));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CancellationReason;
  return Object.hash(runtimeType,_this.id,_this.textAr,_this.audience);
}

@override
String toString() {
  final _this = this as CancellationReason;
  return 'CancellationReason(id: ${_this.id}, textAr: ${_this.textAr}, audience: ${_this.audience})';
}
}

abstract mixin class $CancellationReasonCopyWith<$Res>  {
  factory $CancellationReasonCopyWith(CancellationReason value, $Res Function(CancellationReason) _then) = _$CancellationReasonCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String textAr,@JsonKey(name: 'for') String audience
});
}
class _$CancellationReasonCopyWithImpl<$Res>
    implements $CancellationReasonCopyWith<$Res> {
  _$CancellationReasonCopyWithImpl(this._self, this._then);

  final CancellationReason _self;
  final $Res Function(CancellationReason) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? textAr = null,Object? audience = null,}) {
  return _then(CancellationReason(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,textAr: null == textAr ? _self.textAr : textAr // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

extension CancellationReasonPatterns on CancellationReason {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CancellationReason value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CancellationReason() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CancellationReason value)  $default,){
final _that = this;
switch (_that) {
case _CancellationReason():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CancellationReason value)?  $default,){
final _that = this;
switch (_that) {
case _CancellationReason() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String textAr, @JsonKey(name: 'for')  String audience)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CancellationReason() when $default != null:
return $default(_that.id,_that.textAr,_that.audience);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String textAr, @JsonKey(name: 'for')  String audience)  $default,) {final _that = this;
switch (_that) {
case _CancellationReason():
return $default(_that.id,_that.textAr,_that.audience);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String textAr, @JsonKey(name: 'for')  String audience)?  $default,) {final _that = this;
switch (_that) {
case _CancellationReason() when $default != null:
return $default(_that.id,_that.textAr,_that.audience);case _:
  return null;
}
}
}

@JsonSerializable()

class _CancellationReason implements CancellationReason {
  const _CancellationReason({@IntFromJson() required this.id, required this.textAr, @JsonKey(name: 'for') this.audience = ''});
  factory _CancellationReason.fromJson(Map<String, dynamic> json) => _$CancellationReasonFromJson(json);

@override@IntFromJson() final  int id;
@override final  String textAr;
@override@JsonKey(name: 'for') final  String audience;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancellationReasonCopyWith<_CancellationReason> get copyWith => __$CancellationReasonCopyWithImpl<_CancellationReason>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CancellationReasonToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancellationReason&&(identical(other.id, id) || other.id == id)&&(identical(other.textAr, textAr) || other.textAr == textAr)&&(identical(other.audience, audience) || other.audience == audience));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,textAr,audience);
}

@override
String toString() {
    return 'CancellationReason(id: $id, textAr: $textAr, audience: $audience)';
}
}

abstract mixin class _$CancellationReasonCopyWith<$Res> implements $CancellationReasonCopyWith<$Res> {
  factory _$CancellationReasonCopyWith(_CancellationReason value, $Res Function(_CancellationReason) _then) = __$CancellationReasonCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String textAr,@JsonKey(name: 'for') String audience
});
}
class __$CancellationReasonCopyWithImpl<$Res>
    implements _$CancellationReasonCopyWith<$Res> {
  __$CancellationReasonCopyWithImpl(this._self, this._then);

  final _CancellationReason _self;
  final $Res Function(_CancellationReason) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? textAr = null,Object? audience = null,}) {
  return _then(_CancellationReason(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,textAr: null == textAr ? _self.textAr : textAr // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
}

mixin _$SupportSettings {
 String? get supportPhone; String? get supportWhatsapp; String? get supportEmail;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportSettingsCopyWith<SupportSettings> get copyWith => _$SupportSettingsCopyWithImpl<SupportSettings>(this as SupportSettings, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as SupportSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportSettings&&(identical(other.supportPhone, _this.supportPhone) || other.supportPhone == _this.supportPhone)&&(identical(other.supportWhatsapp, _this.supportWhatsapp) || other.supportWhatsapp == _this.supportWhatsapp)&&(identical(other.supportEmail, _this.supportEmail) || other.supportEmail == _this.supportEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupportSettings;
  return Object.hash(runtimeType,_this.supportPhone,_this.supportWhatsapp,_this.supportEmail);
}

@override
String toString() {
  final _this = this as SupportSettings;
  return 'SupportSettings(supportPhone: ${_this.supportPhone}, supportWhatsapp: ${_this.supportWhatsapp}, supportEmail: ${_this.supportEmail})';
}
}

abstract mixin class $SupportSettingsCopyWith<$Res>  {
  factory $SupportSettingsCopyWith(SupportSettings value, $Res Function(SupportSettings) _then) = _$SupportSettingsCopyWithImpl;
@useResult
$Res call({
 String? supportPhone, String? supportWhatsapp, String? supportEmail
});
}
class _$SupportSettingsCopyWithImpl<$Res>
    implements $SupportSettingsCopyWith<$Res> {
  _$SupportSettingsCopyWithImpl(this._self, this._then);

  final SupportSettings _self;
  final $Res Function(SupportSettings) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? supportPhone = freezed,Object? supportWhatsapp = freezed,Object? supportEmail = freezed,}) {
  return _then(SupportSettings(
supportPhone: freezed == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String?,supportWhatsapp: freezed == supportWhatsapp ? _self.supportWhatsapp : supportWhatsapp // ignore: cast_nullable_to_non_nullable
as String?,supportEmail: freezed == supportEmail ? _self.supportEmail : supportEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

extension SupportSettingsPatterns on SupportSettings {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportSettings() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportSettings value)  $default,){
final _that = this;
switch (_that) {
case _SupportSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportSettings value)?  $default,){
final _that = this;
switch (_that) {
case _SupportSettings() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? supportPhone,  String? supportWhatsapp,  String? supportEmail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportSettings() when $default != null:
return $default(_that.supportPhone,_that.supportWhatsapp,_that.supportEmail);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? supportPhone,  String? supportWhatsapp,  String? supportEmail)  $default,) {final _that = this;
switch (_that) {
case _SupportSettings():
return $default(_that.supportPhone,_that.supportWhatsapp,_that.supportEmail);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? supportPhone,  String? supportWhatsapp,  String? supportEmail)?  $default,) {final _that = this;
switch (_that) {
case _SupportSettings() when $default != null:
return $default(_that.supportPhone,_that.supportWhatsapp,_that.supportEmail);case _:
  return null;
}
}
}

@JsonSerializable()

class _SupportSettings implements SupportSettings {
  const _SupportSettings({this.supportPhone, this.supportWhatsapp, this.supportEmail});
  factory _SupportSettings.fromJson(Map<String, dynamic> json) => _$SupportSettingsFromJson(json);

@override final  String? supportPhone;
@override final  String? supportWhatsapp;
@override final  String? supportEmail;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportSettingsCopyWith<_SupportSettings> get copyWith => __$SupportSettingsCopyWithImpl<_SupportSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportSettings&&(identical(other.supportPhone, supportPhone) || other.supportPhone == supportPhone)&&(identical(other.supportWhatsapp, supportWhatsapp) || other.supportWhatsapp == supportWhatsapp)&&(identical(other.supportEmail, supportEmail) || other.supportEmail == supportEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,supportPhone,supportWhatsapp,supportEmail);
}

@override
String toString() {
    return 'SupportSettings(supportPhone: $supportPhone, supportWhatsapp: $supportWhatsapp, supportEmail: $supportEmail)';
}
}

abstract mixin class _$SupportSettingsCopyWith<$Res> implements $SupportSettingsCopyWith<$Res> {
  factory _$SupportSettingsCopyWith(_SupportSettings value, $Res Function(_SupportSettings) _then) = __$SupportSettingsCopyWithImpl;
@override @useResult
$Res call({
 String? supportPhone, String? supportWhatsapp, String? supportEmail
});
}
class __$SupportSettingsCopyWithImpl<$Res>
    implements _$SupportSettingsCopyWith<$Res> {
  __$SupportSettingsCopyWithImpl(this._self, this._then);

  final _SupportSettings _self;
  final $Res Function(_SupportSettings) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? supportPhone = freezed,Object? supportWhatsapp = freezed,Object? supportEmail = freezed,}) {
  return _then(_SupportSettings(
supportPhone: freezed == supportPhone ? _self.supportPhone : supportPhone // ignore: cast_nullable_to_non_nullable
as String?,supportWhatsapp: freezed == supportWhatsapp ? _self.supportWhatsapp : supportWhatsapp // ignore: cast_nullable_to_non_nullable
as String?,supportEmail: freezed == supportEmail ? _self.supportEmail : supportEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
}

// dart format on
