// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support.dart';

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

mixin _$SupportReply {
@IntFromJson() int get id; String get senderType; String get message;@DateTimeIsoConverter() DateTime get createdAt;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportReplyCopyWith<SupportReply> get copyWith => _$SupportReplyCopyWithImpl<SupportReply>(this as SupportReply, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as SupportReply;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportReply&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.senderType, _this.senderType) || other.senderType == _this.senderType)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupportReply;
  return Object.hash(runtimeType,_this.id,_this.senderType,_this.message,_this.createdAt);
}

@override
String toString() {
  final _this = this as SupportReply;
  return 'SupportReply(id: ${_this.id}, senderType: ${_this.senderType}, message: ${_this.message}, createdAt: ${_this.createdAt})';
}
}

abstract mixin class $SupportReplyCopyWith<$Res>  {
  factory $SupportReplyCopyWith(SupportReply value, $Res Function(SupportReply) _then) = _$SupportReplyCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String senderType, String message,@DateTimeIsoConverter() DateTime createdAt
});
}
class _$SupportReplyCopyWithImpl<$Res>
    implements $SupportReplyCopyWith<$Res> {
  _$SupportReplyCopyWithImpl(this._self, this._then);

  final SupportReply _self;
  final $Res Function(SupportReply) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? senderType = null,Object? message = null,Object? createdAt = null,}) {
  return _then(SupportReply(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,senderType: null == senderType ? _self.senderType : senderType // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
}

extension SupportReplyPatterns on SupportReply {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportReply value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportReply() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportReply value)  $default,){
final _that = this;
switch (_that) {
case _SupportReply():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportReply value)?  $default,){
final _that = this;
switch (_that) {
case _SupportReply() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String senderType,  String message, @DateTimeIsoConverter()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportReply() when $default != null:
return $default(_that.id,_that.senderType,_that.message,_that.createdAt);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String senderType,  String message, @DateTimeIsoConverter()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SupportReply():
return $default(_that.id,_that.senderType,_that.message,_that.createdAt);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String senderType,  String message, @DateTimeIsoConverter()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SupportReply() when $default != null:
return $default(_that.id,_that.senderType,_that.message,_that.createdAt);case _:
  return null;
}
}
}

@JsonSerializable()

class _SupportReply extends SupportReply {
  const _SupportReply({@IntFromJson() required this.id, required this.senderType, required this.message, @DateTimeIsoConverter() required this.createdAt}): super._();
  factory _SupportReply.fromJson(Map<String, dynamic> json) => _$SupportReplyFromJson(json);

@override@IntFromJson() final  int id;
@override final  String senderType;
@override final  String message;
@override@DateTimeIsoConverter() final  DateTime createdAt;

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportReplyCopyWith<_SupportReply> get copyWith => __$SupportReplyCopyWithImpl<_SupportReply>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportReplyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportReply&&(identical(other.id, id) || other.id == id)&&(identical(other.senderType, senderType) || other.senderType == senderType)&&(identical(other.message, message) || other.message == message)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,senderType,message,createdAt);
}

@override
String toString() {
    return 'SupportReply(id: $id, senderType: $senderType, message: $message, createdAt: $createdAt)';
}
}

abstract mixin class _$SupportReplyCopyWith<$Res> implements $SupportReplyCopyWith<$Res> {
  factory _$SupportReplyCopyWith(_SupportReply value, $Res Function(_SupportReply) _then) = __$SupportReplyCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String senderType, String message,@DateTimeIsoConverter() DateTime createdAt
});
}
class __$SupportReplyCopyWithImpl<$Res>
    implements _$SupportReplyCopyWith<$Res> {
  __$SupportReplyCopyWithImpl(this._self, this._then);

  final _SupportReply _self;
  final $Res Function(_SupportReply) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? senderType = null,Object? message = null,Object? createdAt = null,}) {
  return _then(_SupportReply(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,senderType: null == senderType ? _self.senderType : senderType // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
}

mixin _$SupportTicket {
@IntFromJson() int get id; String get category; String get subject; String? get description; String? get priority;@JsonKey(unknownEnumValue: TicketStatus.unknown) TicketStatus get status; String? get adminResponse;@DateTimeIsoConverter() DateTime get createdAt; List<SupportReply> get replies;
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportTicketCopyWith<SupportTicket> get copyWith => _$SupportTicketCopyWithImpl<SupportTicket>(this as SupportTicket, _$identity);

  Map<String, dynamic> toJson();

@override
bool operator ==(Object other) {
  final _this = this as SupportTicket;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportTicket&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.subject, _this.subject) || other.subject == _this.subject)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.adminResponse, _this.adminResponse) || other.adminResponse == _this.adminResponse)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.replies, _this.replies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SupportTicket;
  return Object.hash(runtimeType,_this.id,_this.category,_this.subject,_this.description,_this.priority,_this.status,_this.adminResponse,_this.createdAt,const DeepCollectionEquality().hash(_this.replies));
}

@override
String toString() {
  final _this = this as SupportTicket;
  return 'SupportTicket(id: ${_this.id}, category: ${_this.category}, subject: ${_this.subject}, description: ${_this.description}, priority: ${_this.priority}, status: ${_this.status}, adminResponse: ${_this.adminResponse}, createdAt: ${_this.createdAt}, replies: ${_this.replies})';
}
}

abstract mixin class $SupportTicketCopyWith<$Res>  {
  factory $SupportTicketCopyWith(SupportTicket value, $Res Function(SupportTicket) _then) = _$SupportTicketCopyWithImpl;
@useResult
$Res call({
@IntFromJson() int id, String category, String subject, String? description, String? priority,@JsonKey(unknownEnumValue: TicketStatus.unknown) TicketStatus status, String? adminResponse,@DateTimeIsoConverter() DateTime createdAt, List<SupportReply> replies
});
}
class _$SupportTicketCopyWithImpl<$Res>
    implements $SupportTicketCopyWith<$Res> {
  _$SupportTicketCopyWithImpl(this._self, this._then);

  final SupportTicket _self;
  final $Res Function(SupportTicket) _then;

@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? subject = null,Object? description = freezed,Object? priority = freezed,Object? status = null,Object? adminResponse = freezed,Object? createdAt = null,Object? replies = null,}) {
  return _then(SupportTicket(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TicketStatus,adminResponse: freezed == adminResponse ? _self.adminResponse : adminResponse // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,replies: null == replies ? _self.replies : replies // ignore: cast_nullable_to_non_nullable
as List<SupportReply>,
  ));
}
}

extension SupportTicketPatterns on SupportTicket {
@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportTicket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportTicket() when $default != null:
return $default(_that);case _:
  return orElse();
}
}

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportTicket value)  $default,){
final _that = this;
switch (_that) {
case _SupportTicket():
return $default(_that);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportTicket value)?  $default,){
final _that = this;
switch (_that) {
case _SupportTicket() when $default != null:
return $default(_that);case _:
  return null;
}
}

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String category,  String subject,  String? description,  String? priority, @JsonKey(unknownEnumValue: TicketStatus.unknown)  TicketStatus status,  String? adminResponse, @DateTimeIsoConverter()  DateTime createdAt,  List<SupportReply> replies)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportTicket() when $default != null:
return $default(_that.id,_that.category,_that.subject,_that.description,_that.priority,_that.status,_that.adminResponse,_that.createdAt,_that.replies);case _:
  return orElse();
}
}

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@IntFromJson()  int id,  String category,  String subject,  String? description,  String? priority, @JsonKey(unknownEnumValue: TicketStatus.unknown)  TicketStatus status,  String? adminResponse, @DateTimeIsoConverter()  DateTime createdAt,  List<SupportReply> replies)  $default,) {final _that = this;
switch (_that) {
case _SupportTicket():
return $default(_that.id,_that.category,_that.subject,_that.description,_that.priority,_that.status,_that.adminResponse,_that.createdAt,_that.replies);case _:
  throw StateError('Unexpected subclass');
}
}

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@IntFromJson()  int id,  String category,  String subject,  String? description,  String? priority, @JsonKey(unknownEnumValue: TicketStatus.unknown)  TicketStatus status,  String? adminResponse, @DateTimeIsoConverter()  DateTime createdAt,  List<SupportReply> replies)?  $default,) {final _that = this;
switch (_that) {
case _SupportTicket() when $default != null:
return $default(_that.id,_that.category,_that.subject,_that.description,_that.priority,_that.status,_that.adminResponse,_that.createdAt,_that.replies);case _:
  return null;
}
}
}

@JsonSerializable()

class _SupportTicket extends SupportTicket {
  const _SupportTicket({@IntFromJson() required this.id, required this.category, required this.subject, this.description, this.priority, @JsonKey(unknownEnumValue: TicketStatus.unknown) this.status = TicketStatus.open, this.adminResponse, @DateTimeIsoConverter() required this.createdAt,  List<SupportReply> replies = const <SupportReply>[]}): _replies = replies,super._();
  factory _SupportTicket.fromJson(Map<String, dynamic> json) => _$SupportTicketFromJson(json);

@override@IntFromJson() final  int id;
@override final  String category;
@override final  String subject;
@override final  String? description;
@override final  String? priority;
@override@JsonKey(unknownEnumValue: TicketStatus.unknown) final  TicketStatus status;
@override final  String? adminResponse;
@override@DateTimeIsoConverter() final  DateTime createdAt;
 final  List<SupportReply> _replies;
@override@JsonKey() List<SupportReply> get replies {
  if (_replies is EqualUnmodifiableListView) return _replies;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_replies);
}

@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportTicketCopyWith<_SupportTicket> get copyWith => __$SupportTicketCopyWithImpl<_SupportTicket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportTicketToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportTicket&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.subject, subject) || other.subject == subject)&&(identical(other.description, description) || other.description == description)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.status, status) || other.status == status)&&(identical(other.adminResponse, adminResponse) || other.adminResponse == adminResponse)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.replies, _replies));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,subject,description,priority,status,adminResponse,createdAt,const DeepCollectionEquality().hash(_replies));
}

@override
String toString() {
    return 'SupportTicket(id: $id, category: $category, subject: $subject, description: $description, priority: $priority, status: $status, adminResponse: $adminResponse, createdAt: $createdAt, replies: $replies)';
}
}

abstract mixin class _$SupportTicketCopyWith<$Res> implements $SupportTicketCopyWith<$Res> {
  factory _$SupportTicketCopyWith(_SupportTicket value, $Res Function(_SupportTicket) _then) = __$SupportTicketCopyWithImpl;
@override @useResult
$Res call({
@IntFromJson() int id, String category, String subject, String? description, String? priority,@JsonKey(unknownEnumValue: TicketStatus.unknown) TicketStatus status, String? adminResponse,@DateTimeIsoConverter() DateTime createdAt, List<SupportReply> replies
});
}
class __$SupportTicketCopyWithImpl<$Res>
    implements _$SupportTicketCopyWith<$Res> {
  __$SupportTicketCopyWithImpl(this._self, this._then);

  final _SupportTicket _self;
  final $Res Function(_SupportTicket) _then;

@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? subject = null,Object? description = freezed,Object? priority = freezed,Object? status = null,Object? adminResponse = freezed,Object? createdAt = null,Object? replies = null,}) {
  return _then(_SupportTicket(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,subject: null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,priority: freezed == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TicketStatus,adminResponse: freezed == adminResponse ? _self.adminResponse : adminResponse // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,replies: null == replies ? _self._replies : replies // ignore: cast_nullable_to_non_nullable
as List<SupportReply>,
  ));
}
}

// dart format on
