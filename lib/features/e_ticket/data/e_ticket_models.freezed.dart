// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'e_ticket_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EticketSummary {

@JsonKey(name: 'ticket_code') String get ticketCode;@JsonKey(name: 'kode_tiket') String get ticketCodeAlt;@JsonKey(name: 'event_id', fromJson: idFromJson) String? get eventId;@JsonKey(name: 'event_name') String? get eventName;@JsonKey(name: 'nama_event') String? get eventNameAlt;@JsonKey(name: 'category_name') String? get categoryName;@JsonKey(name: 'nama_kategori') String? get categoryNameAlt;@JsonKey(name: 'owner_name') String? get ownerName;@JsonKey(name: 'pemegang_tiket') String? get ownerNameAlt;@JsonKey(name: 'status') String get status;@JsonKey(name: 'used_at', fromJson: dateFromJson) DateTime? get usedAt;@JsonKey(name: 'created_at', fromJson: dateFromJson) DateTime? get createdAt;
/// Create a copy of EticketSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EticketSummaryCopyWith<EticketSummary> get copyWith => _$EticketSummaryCopyWithImpl<EticketSummary>(this as EticketSummary, _$identity);

  /// Serializes this EticketSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EticketSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EticketSummary&&(identical(other.ticketCode, _this.ticketCode) || other.ticketCode == _this.ticketCode)&&(identical(other.ticketCodeAlt, _this.ticketCodeAlt) || other.ticketCodeAlt == _this.ticketCodeAlt)&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.eventName, _this.eventName) || other.eventName == _this.eventName)&&(identical(other.eventNameAlt, _this.eventNameAlt) || other.eventNameAlt == _this.eventNameAlt)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.categoryNameAlt, _this.categoryNameAlt) || other.categoryNameAlt == _this.categoryNameAlt)&&(identical(other.ownerName, _this.ownerName) || other.ownerName == _this.ownerName)&&(identical(other.ownerNameAlt, _this.ownerNameAlt) || other.ownerNameAlt == _this.ownerNameAlt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.usedAt, _this.usedAt) || other.usedAt == _this.usedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EticketSummary;
  return Object.hash(runtimeType,_this.ticketCode,_this.ticketCodeAlt,_this.eventId,_this.eventName,_this.eventNameAlt,_this.categoryName,_this.categoryNameAlt,_this.ownerName,_this.ownerNameAlt,_this.status,_this.usedAt,_this.createdAt);
}

@override
String toString() {
  final _this = this as EticketSummary;
  return 'EticketSummary(ticketCode: ${_this.ticketCode}, ticketCodeAlt: ${_this.ticketCodeAlt}, eventId: ${_this.eventId}, eventName: ${_this.eventName}, eventNameAlt: ${_this.eventNameAlt}, categoryName: ${_this.categoryName}, categoryNameAlt: ${_this.categoryNameAlt}, ownerName: ${_this.ownerName}, ownerNameAlt: ${_this.ownerNameAlt}, status: ${_this.status}, usedAt: ${_this.usedAt}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $EticketSummaryCopyWith<$Res>  {
  factory $EticketSummaryCopyWith(EticketSummary value, $Res Function(EticketSummary) _then) = _$EticketSummaryCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ticket_code') String ticketCode,@JsonKey(name: 'kode_tiket') String ticketCodeAlt,@JsonKey(name: 'event_id', fromJson: idFromJson) String? eventId,@JsonKey(name: 'event_name') String? eventName,@JsonKey(name: 'nama_event') String? eventNameAlt,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'nama_kategori') String? categoryNameAlt,@JsonKey(name: 'owner_name') String? ownerName,@JsonKey(name: 'pemegang_tiket') String? ownerNameAlt,@JsonKey(name: 'status') String status,@JsonKey(name: 'used_at', fromJson: dateFromJson) DateTime? usedAt,@JsonKey(name: 'created_at', fromJson: dateFromJson) DateTime? createdAt
});




}
/// @nodoc
class _$EticketSummaryCopyWithImpl<$Res>
    implements $EticketSummaryCopyWith<$Res> {
  _$EticketSummaryCopyWithImpl(this._self, this._then);

  final EticketSummary _self;
  final $Res Function(EticketSummary) _then;

/// Create a copy of EticketSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ticketCode = null,Object? ticketCodeAlt = null,Object? eventId = freezed,Object? eventName = freezed,Object? eventNameAlt = freezed,Object? categoryName = freezed,Object? categoryNameAlt = freezed,Object? ownerName = freezed,Object? ownerNameAlt = freezed,Object? status = null,Object? usedAt = freezed,Object? createdAt = freezed,}) {
  return _then(EticketSummary(
ticketCode: null == ticketCode ? _self.ticketCode : ticketCode // ignore: cast_nullable_to_non_nullable
as String,ticketCodeAlt: null == ticketCodeAlt ? _self.ticketCodeAlt : ticketCodeAlt // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,eventName: freezed == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String?,eventNameAlt: freezed == eventNameAlt ? _self.eventNameAlt : eventNameAlt // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryNameAlt: freezed == categoryNameAlt ? _self.categoryNameAlt : categoryNameAlt // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,ownerNameAlt: freezed == ownerNameAlt ? _self.ownerNameAlt : ownerNameAlt // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [EticketSummary].
extension EticketSummaryPatterns on EticketSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EticketSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EticketSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EticketSummary value)  $default,){
final _that = this;
switch (_that) {
case _EticketSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EticketSummary value)?  $default,){
final _that = this;
switch (_that) {
case _EticketSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ticket_code')  String ticketCode, @JsonKey(name: 'kode_tiket')  String ticketCodeAlt, @JsonKey(name: 'event_id', fromJson: idFromJson)  String? eventId, @JsonKey(name: 'event_name')  String? eventName, @JsonKey(name: 'nama_event')  String? eventNameAlt, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'nama_kategori')  String? categoryNameAlt, @JsonKey(name: 'owner_name')  String? ownerName, @JsonKey(name: 'pemegang_tiket')  String? ownerNameAlt, @JsonKey(name: 'status')  String status, @JsonKey(name: 'used_at', fromJson: dateFromJson)  DateTime? usedAt, @JsonKey(name: 'created_at', fromJson: dateFromJson)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EticketSummary() when $default != null:
return $default(_that.ticketCode,_that.ticketCodeAlt,_that.eventId,_that.eventName,_that.eventNameAlt,_that.categoryName,_that.categoryNameAlt,_that.ownerName,_that.ownerNameAlt,_that.status,_that.usedAt,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ticket_code')  String ticketCode, @JsonKey(name: 'kode_tiket')  String ticketCodeAlt, @JsonKey(name: 'event_id', fromJson: idFromJson)  String? eventId, @JsonKey(name: 'event_name')  String? eventName, @JsonKey(name: 'nama_event')  String? eventNameAlt, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'nama_kategori')  String? categoryNameAlt, @JsonKey(name: 'owner_name')  String? ownerName, @JsonKey(name: 'pemegang_tiket')  String? ownerNameAlt, @JsonKey(name: 'status')  String status, @JsonKey(name: 'used_at', fromJson: dateFromJson)  DateTime? usedAt, @JsonKey(name: 'created_at', fromJson: dateFromJson)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _EticketSummary():
return $default(_that.ticketCode,_that.ticketCodeAlt,_that.eventId,_that.eventName,_that.eventNameAlt,_that.categoryName,_that.categoryNameAlt,_that.ownerName,_that.ownerNameAlt,_that.status,_that.usedAt,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ticket_code')  String ticketCode, @JsonKey(name: 'kode_tiket')  String ticketCodeAlt, @JsonKey(name: 'event_id', fromJson: idFromJson)  String? eventId, @JsonKey(name: 'event_name')  String? eventName, @JsonKey(name: 'nama_event')  String? eventNameAlt, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'nama_kategori')  String? categoryNameAlt, @JsonKey(name: 'owner_name')  String? ownerName, @JsonKey(name: 'pemegang_tiket')  String? ownerNameAlt, @JsonKey(name: 'status')  String status, @JsonKey(name: 'used_at', fromJson: dateFromJson)  DateTime? usedAt, @JsonKey(name: 'created_at', fromJson: dateFromJson)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _EticketSummary() when $default != null:
return $default(_that.ticketCode,_that.ticketCodeAlt,_that.eventId,_that.eventName,_that.eventNameAlt,_that.categoryName,_that.categoryNameAlt,_that.ownerName,_that.ownerNameAlt,_that.status,_that.usedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EticketSummary implements EticketSummary {
  const _EticketSummary({@JsonKey(name: 'ticket_code') this.ticketCode = '', @JsonKey(name: 'kode_tiket') this.ticketCodeAlt = '', @JsonKey(name: 'event_id', fromJson: idFromJson) this.eventId, @JsonKey(name: 'event_name') this.eventName, @JsonKey(name: 'nama_event') this.eventNameAlt, @JsonKey(name: 'category_name') this.categoryName, @JsonKey(name: 'nama_kategori') this.categoryNameAlt, @JsonKey(name: 'owner_name') this.ownerName, @JsonKey(name: 'pemegang_tiket') this.ownerNameAlt, @JsonKey(name: 'status') this.status = '', @JsonKey(name: 'used_at', fromJson: dateFromJson) this.usedAt, @JsonKey(name: 'created_at', fromJson: dateFromJson) this.createdAt});
  factory _EticketSummary.fromJson(Map<String, dynamic> json) => _$EticketSummaryFromJson(json);

@override@JsonKey(name: 'ticket_code') final  String ticketCode;
@override@JsonKey(name: 'kode_tiket') final  String ticketCodeAlt;
@override@JsonKey(name: 'event_id', fromJson: idFromJson) final  String? eventId;
@override@JsonKey(name: 'event_name') final  String? eventName;
@override@JsonKey(name: 'nama_event') final  String? eventNameAlt;
@override@JsonKey(name: 'category_name') final  String? categoryName;
@override@JsonKey(name: 'nama_kategori') final  String? categoryNameAlt;
@override@JsonKey(name: 'owner_name') final  String? ownerName;
@override@JsonKey(name: 'pemegang_tiket') final  String? ownerNameAlt;
@override@JsonKey(name: 'status') final  String status;
@override@JsonKey(name: 'used_at', fromJson: dateFromJson) final  DateTime? usedAt;
@override@JsonKey(name: 'created_at', fromJson: dateFromJson) final  DateTime? createdAt;

/// Create a copy of EticketSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EticketSummaryCopyWith<_EticketSummary> get copyWith => __$EticketSummaryCopyWithImpl<_EticketSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EticketSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EticketSummary&&(identical(other.ticketCode, ticketCode) || other.ticketCode == ticketCode)&&(identical(other.ticketCodeAlt, ticketCodeAlt) || other.ticketCodeAlt == ticketCodeAlt)&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.eventNameAlt, eventNameAlt) || other.eventNameAlt == eventNameAlt)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryNameAlt, categoryNameAlt) || other.categoryNameAlt == categoryNameAlt)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.ownerNameAlt, ownerNameAlt) || other.ownerNameAlt == ownerNameAlt)&&(identical(other.status, status) || other.status == status)&&(identical(other.usedAt, usedAt) || other.usedAt == usedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ticketCode,ticketCodeAlt,eventId,eventName,eventNameAlt,categoryName,categoryNameAlt,ownerName,ownerNameAlt,status,usedAt,createdAt);
}

@override
String toString() {
    return 'EticketSummary(ticketCode: $ticketCode, ticketCodeAlt: $ticketCodeAlt, eventId: $eventId, eventName: $eventName, eventNameAlt: $eventNameAlt, categoryName: $categoryName, categoryNameAlt: $categoryNameAlt, ownerName: $ownerName, ownerNameAlt: $ownerNameAlt, status: $status, usedAt: $usedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$EticketSummaryCopyWith<$Res> implements $EticketSummaryCopyWith<$Res> {
  factory _$EticketSummaryCopyWith(_EticketSummary value, $Res Function(_EticketSummary) _then) = __$EticketSummaryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ticket_code') String ticketCode,@JsonKey(name: 'kode_tiket') String ticketCodeAlt,@JsonKey(name: 'event_id', fromJson: idFromJson) String? eventId,@JsonKey(name: 'event_name') String? eventName,@JsonKey(name: 'nama_event') String? eventNameAlt,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'nama_kategori') String? categoryNameAlt,@JsonKey(name: 'owner_name') String? ownerName,@JsonKey(name: 'pemegang_tiket') String? ownerNameAlt,@JsonKey(name: 'status') String status,@JsonKey(name: 'used_at', fromJson: dateFromJson) DateTime? usedAt,@JsonKey(name: 'created_at', fromJson: dateFromJson) DateTime? createdAt
});




}
/// @nodoc
class __$EticketSummaryCopyWithImpl<$Res>
    implements _$EticketSummaryCopyWith<$Res> {
  __$EticketSummaryCopyWithImpl(this._self, this._then);

  final _EticketSummary _self;
  final $Res Function(_EticketSummary) _then;

/// Create a copy of EticketSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ticketCode = null,Object? ticketCodeAlt = null,Object? eventId = freezed,Object? eventName = freezed,Object? eventNameAlt = freezed,Object? categoryName = freezed,Object? categoryNameAlt = freezed,Object? ownerName = freezed,Object? ownerNameAlt = freezed,Object? status = null,Object? usedAt = freezed,Object? createdAt = freezed,}) {
  return _then(_EticketSummary(
ticketCode: null == ticketCode ? _self.ticketCode : ticketCode // ignore: cast_nullable_to_non_nullable
as String,ticketCodeAlt: null == ticketCodeAlt ? _self.ticketCodeAlt : ticketCodeAlt // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,eventName: freezed == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String?,eventNameAlt: freezed == eventNameAlt ? _self.eventNameAlt : eventNameAlt // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryNameAlt: freezed == categoryNameAlt ? _self.categoryNameAlt : categoryNameAlt // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,ownerNameAlt: freezed == ownerNameAlt ? _self.ownerNameAlt : ownerNameAlt // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$EticketDetail {

@JsonKey(name: 'ticket_code') String get ticketCode;@JsonKey(name: 'kode_tiket') String get ticketCodeAlt;@JsonKey(name: 'event_id', fromJson: idFromJson) String? get eventId;@JsonKey(name: 'event_name') String? get eventName;@JsonKey(name: 'nama_event') String? get eventNameAlt;@JsonKey(name: 'category_name') String? get categoryName;@JsonKey(name: 'nama_kategori') String? get categoryNameAlt;@JsonKey(name: 'category_id', fromJson: idFromJson) String? get categoryId;@JsonKey(name: 'owner_name') String? get ownerName;@JsonKey(name: 'pemegang_tiket') String? get ownerNameAlt;@JsonKey(name: 'status') String get status;@JsonKey(name: 'qr_secret') String? get qrSecret;@JsonKey(name: 'qr_code') String? get qrCode;@JsonKey(name: 'qr_data') String? get qrData;@JsonKey(name: 'used_at', fromJson: dateFromJson) DateTime? get usedAt;@JsonKey(name: 'created_at', fromJson: dateFromJson) DateTime? get createdAt;@JsonKey(name: 'event_start', fromJson: dateFromJson) DateTime? get eventStart;@JsonKey(name: 'tanggal_mulai', fromJson: dateFromJson) DateTime? get eventStartAlt;@JsonKey(name: 'venue') String? get venue;@JsonKey(name: 'alamat') String? get venueAlt;
/// Create a copy of EticketDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EticketDetailCopyWith<EticketDetail> get copyWith => _$EticketDetailCopyWithImpl<EticketDetail>(this as EticketDetail, _$identity);

  /// Serializes this EticketDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EticketDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EticketDetail&&(identical(other.ticketCode, _this.ticketCode) || other.ticketCode == _this.ticketCode)&&(identical(other.ticketCodeAlt, _this.ticketCodeAlt) || other.ticketCodeAlt == _this.ticketCodeAlt)&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.eventName, _this.eventName) || other.eventName == _this.eventName)&&(identical(other.eventNameAlt, _this.eventNameAlt) || other.eventNameAlt == _this.eventNameAlt)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.categoryNameAlt, _this.categoryNameAlt) || other.categoryNameAlt == _this.categoryNameAlt)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.ownerName, _this.ownerName) || other.ownerName == _this.ownerName)&&(identical(other.ownerNameAlt, _this.ownerNameAlt) || other.ownerNameAlt == _this.ownerNameAlt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.qrSecret, _this.qrSecret) || other.qrSecret == _this.qrSecret)&&(identical(other.qrCode, _this.qrCode) || other.qrCode == _this.qrCode)&&(identical(other.qrData, _this.qrData) || other.qrData == _this.qrData)&&(identical(other.usedAt, _this.usedAt) || other.usedAt == _this.usedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.eventStart, _this.eventStart) || other.eventStart == _this.eventStart)&&(identical(other.eventStartAlt, _this.eventStartAlt) || other.eventStartAlt == _this.eventStartAlt)&&(identical(other.venue, _this.venue) || other.venue == _this.venue)&&(identical(other.venueAlt, _this.venueAlt) || other.venueAlt == _this.venueAlt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EticketDetail;
  return Object.hashAll([runtimeType,_this.ticketCode,_this.ticketCodeAlt,_this.eventId,_this.eventName,_this.eventNameAlt,_this.categoryName,_this.categoryNameAlt,_this.categoryId,_this.ownerName,_this.ownerNameAlt,_this.status,_this.qrSecret,_this.qrCode,_this.qrData,_this.usedAt,_this.createdAt,_this.eventStart,_this.eventStartAlt,_this.venue,_this.venueAlt]);
}

@override
String toString() {
  final _this = this as EticketDetail;
  return 'EticketDetail(ticketCode: ${_this.ticketCode}, ticketCodeAlt: ${_this.ticketCodeAlt}, eventId: ${_this.eventId}, eventName: ${_this.eventName}, eventNameAlt: ${_this.eventNameAlt}, categoryName: ${_this.categoryName}, categoryNameAlt: ${_this.categoryNameAlt}, categoryId: ${_this.categoryId}, ownerName: ${_this.ownerName}, ownerNameAlt: ${_this.ownerNameAlt}, status: ${_this.status}, qrSecret: ${_this.qrSecret}, qrCode: ${_this.qrCode}, qrData: ${_this.qrData}, usedAt: ${_this.usedAt}, createdAt: ${_this.createdAt}, eventStart: ${_this.eventStart}, eventStartAlt: ${_this.eventStartAlt}, venue: ${_this.venue}, venueAlt: ${_this.venueAlt})';
}


}

/// @nodoc
abstract mixin class $EticketDetailCopyWith<$Res>  {
  factory $EticketDetailCopyWith(EticketDetail value, $Res Function(EticketDetail) _then) = _$EticketDetailCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ticket_code') String ticketCode,@JsonKey(name: 'kode_tiket') String ticketCodeAlt,@JsonKey(name: 'event_id', fromJson: idFromJson) String? eventId,@JsonKey(name: 'event_name') String? eventName,@JsonKey(name: 'nama_event') String? eventNameAlt,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'nama_kategori') String? categoryNameAlt,@JsonKey(name: 'category_id', fromJson: idFromJson) String? categoryId,@JsonKey(name: 'owner_name') String? ownerName,@JsonKey(name: 'pemegang_tiket') String? ownerNameAlt,@JsonKey(name: 'status') String status,@JsonKey(name: 'qr_secret') String? qrSecret,@JsonKey(name: 'qr_code') String? qrCode,@JsonKey(name: 'qr_data') String? qrData,@JsonKey(name: 'used_at', fromJson: dateFromJson) DateTime? usedAt,@JsonKey(name: 'created_at', fromJson: dateFromJson) DateTime? createdAt,@JsonKey(name: 'event_start', fromJson: dateFromJson) DateTime? eventStart,@JsonKey(name: 'tanggal_mulai', fromJson: dateFromJson) DateTime? eventStartAlt,@JsonKey(name: 'venue') String? venue,@JsonKey(name: 'alamat') String? venueAlt
});




}
/// @nodoc
class _$EticketDetailCopyWithImpl<$Res>
    implements $EticketDetailCopyWith<$Res> {
  _$EticketDetailCopyWithImpl(this._self, this._then);

  final EticketDetail _self;
  final $Res Function(EticketDetail) _then;

/// Create a copy of EticketDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ticketCode = null,Object? ticketCodeAlt = null,Object? eventId = freezed,Object? eventName = freezed,Object? eventNameAlt = freezed,Object? categoryName = freezed,Object? categoryNameAlt = freezed,Object? categoryId = freezed,Object? ownerName = freezed,Object? ownerNameAlt = freezed,Object? status = null,Object? qrSecret = freezed,Object? qrCode = freezed,Object? qrData = freezed,Object? usedAt = freezed,Object? createdAt = freezed,Object? eventStart = freezed,Object? eventStartAlt = freezed,Object? venue = freezed,Object? venueAlt = freezed,}) {
  return _then(EticketDetail(
ticketCode: null == ticketCode ? _self.ticketCode : ticketCode // ignore: cast_nullable_to_non_nullable
as String,ticketCodeAlt: null == ticketCodeAlt ? _self.ticketCodeAlt : ticketCodeAlt // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,eventName: freezed == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String?,eventNameAlt: freezed == eventNameAlt ? _self.eventNameAlt : eventNameAlt // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryNameAlt: freezed == categoryNameAlt ? _self.categoryNameAlt : categoryNameAlt // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,ownerNameAlt: freezed == ownerNameAlt ? _self.ownerNameAlt : ownerNameAlt // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,qrSecret: freezed == qrSecret ? _self.qrSecret : qrSecret // ignore: cast_nullable_to_non_nullable
as String?,qrCode: freezed == qrCode ? _self.qrCode : qrCode // ignore: cast_nullable_to_non_nullable
as String?,qrData: freezed == qrData ? _self.qrData : qrData // ignore: cast_nullable_to_non_nullable
as String?,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,eventStart: freezed == eventStart ? _self.eventStart : eventStart // ignore: cast_nullable_to_non_nullable
as DateTime?,eventStartAlt: freezed == eventStartAlt ? _self.eventStartAlt : eventStartAlt // ignore: cast_nullable_to_non_nullable
as DateTime?,venue: freezed == venue ? _self.venue : venue // ignore: cast_nullable_to_non_nullable
as String?,venueAlt: freezed == venueAlt ? _self.venueAlt : venueAlt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EticketDetail].
extension EticketDetailPatterns on EticketDetail {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EticketDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EticketDetail() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EticketDetail value)  $default,){
final _that = this;
switch (_that) {
case _EticketDetail():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EticketDetail value)?  $default,){
final _that = this;
switch (_that) {
case _EticketDetail() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ticket_code')  String ticketCode, @JsonKey(name: 'kode_tiket')  String ticketCodeAlt, @JsonKey(name: 'event_id', fromJson: idFromJson)  String? eventId, @JsonKey(name: 'event_name')  String? eventName, @JsonKey(name: 'nama_event')  String? eventNameAlt, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'nama_kategori')  String? categoryNameAlt, @JsonKey(name: 'category_id', fromJson: idFromJson)  String? categoryId, @JsonKey(name: 'owner_name')  String? ownerName, @JsonKey(name: 'pemegang_tiket')  String? ownerNameAlt, @JsonKey(name: 'status')  String status, @JsonKey(name: 'qr_secret')  String? qrSecret, @JsonKey(name: 'qr_code')  String? qrCode, @JsonKey(name: 'qr_data')  String? qrData, @JsonKey(name: 'used_at', fromJson: dateFromJson)  DateTime? usedAt, @JsonKey(name: 'created_at', fromJson: dateFromJson)  DateTime? createdAt, @JsonKey(name: 'event_start', fromJson: dateFromJson)  DateTime? eventStart, @JsonKey(name: 'tanggal_mulai', fromJson: dateFromJson)  DateTime? eventStartAlt, @JsonKey(name: 'venue')  String? venue, @JsonKey(name: 'alamat')  String? venueAlt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EticketDetail() when $default != null:
return $default(_that.ticketCode,_that.ticketCodeAlt,_that.eventId,_that.eventName,_that.eventNameAlt,_that.categoryName,_that.categoryNameAlt,_that.categoryId,_that.ownerName,_that.ownerNameAlt,_that.status,_that.qrSecret,_that.qrCode,_that.qrData,_that.usedAt,_that.createdAt,_that.eventStart,_that.eventStartAlt,_that.venue,_that.venueAlt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ticket_code')  String ticketCode, @JsonKey(name: 'kode_tiket')  String ticketCodeAlt, @JsonKey(name: 'event_id', fromJson: idFromJson)  String? eventId, @JsonKey(name: 'event_name')  String? eventName, @JsonKey(name: 'nama_event')  String? eventNameAlt, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'nama_kategori')  String? categoryNameAlt, @JsonKey(name: 'category_id', fromJson: idFromJson)  String? categoryId, @JsonKey(name: 'owner_name')  String? ownerName, @JsonKey(name: 'pemegang_tiket')  String? ownerNameAlt, @JsonKey(name: 'status')  String status, @JsonKey(name: 'qr_secret')  String? qrSecret, @JsonKey(name: 'qr_code')  String? qrCode, @JsonKey(name: 'qr_data')  String? qrData, @JsonKey(name: 'used_at', fromJson: dateFromJson)  DateTime? usedAt, @JsonKey(name: 'created_at', fromJson: dateFromJson)  DateTime? createdAt, @JsonKey(name: 'event_start', fromJson: dateFromJson)  DateTime? eventStart, @JsonKey(name: 'tanggal_mulai', fromJson: dateFromJson)  DateTime? eventStartAlt, @JsonKey(name: 'venue')  String? venue, @JsonKey(name: 'alamat')  String? venueAlt)  $default,) {final _that = this;
switch (_that) {
case _EticketDetail():
return $default(_that.ticketCode,_that.ticketCodeAlt,_that.eventId,_that.eventName,_that.eventNameAlt,_that.categoryName,_that.categoryNameAlt,_that.categoryId,_that.ownerName,_that.ownerNameAlt,_that.status,_that.qrSecret,_that.qrCode,_that.qrData,_that.usedAt,_that.createdAt,_that.eventStart,_that.eventStartAlt,_that.venue,_that.venueAlt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ticket_code')  String ticketCode, @JsonKey(name: 'kode_tiket')  String ticketCodeAlt, @JsonKey(name: 'event_id', fromJson: idFromJson)  String? eventId, @JsonKey(name: 'event_name')  String? eventName, @JsonKey(name: 'nama_event')  String? eventNameAlt, @JsonKey(name: 'category_name')  String? categoryName, @JsonKey(name: 'nama_kategori')  String? categoryNameAlt, @JsonKey(name: 'category_id', fromJson: idFromJson)  String? categoryId, @JsonKey(name: 'owner_name')  String? ownerName, @JsonKey(name: 'pemegang_tiket')  String? ownerNameAlt, @JsonKey(name: 'status')  String status, @JsonKey(name: 'qr_secret')  String? qrSecret, @JsonKey(name: 'qr_code')  String? qrCode, @JsonKey(name: 'qr_data')  String? qrData, @JsonKey(name: 'used_at', fromJson: dateFromJson)  DateTime? usedAt, @JsonKey(name: 'created_at', fromJson: dateFromJson)  DateTime? createdAt, @JsonKey(name: 'event_start', fromJson: dateFromJson)  DateTime? eventStart, @JsonKey(name: 'tanggal_mulai', fromJson: dateFromJson)  DateTime? eventStartAlt, @JsonKey(name: 'venue')  String? venue, @JsonKey(name: 'alamat')  String? venueAlt)?  $default,) {final _that = this;
switch (_that) {
case _EticketDetail() when $default != null:
return $default(_that.ticketCode,_that.ticketCodeAlt,_that.eventId,_that.eventName,_that.eventNameAlt,_that.categoryName,_that.categoryNameAlt,_that.categoryId,_that.ownerName,_that.ownerNameAlt,_that.status,_that.qrSecret,_that.qrCode,_that.qrData,_that.usedAt,_that.createdAt,_that.eventStart,_that.eventStartAlt,_that.venue,_that.venueAlt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EticketDetail implements EticketDetail {
  const _EticketDetail({@JsonKey(name: 'ticket_code') this.ticketCode = '', @JsonKey(name: 'kode_tiket') this.ticketCodeAlt = '', @JsonKey(name: 'event_id', fromJson: idFromJson) this.eventId, @JsonKey(name: 'event_name') this.eventName, @JsonKey(name: 'nama_event') this.eventNameAlt, @JsonKey(name: 'category_name') this.categoryName, @JsonKey(name: 'nama_kategori') this.categoryNameAlt, @JsonKey(name: 'category_id', fromJson: idFromJson) this.categoryId, @JsonKey(name: 'owner_name') this.ownerName, @JsonKey(name: 'pemegang_tiket') this.ownerNameAlt, @JsonKey(name: 'status') this.status = '', @JsonKey(name: 'qr_secret') this.qrSecret, @JsonKey(name: 'qr_code') this.qrCode, @JsonKey(name: 'qr_data') this.qrData, @JsonKey(name: 'used_at', fromJson: dateFromJson) this.usedAt, @JsonKey(name: 'created_at', fromJson: dateFromJson) this.createdAt, @JsonKey(name: 'event_start', fromJson: dateFromJson) this.eventStart, @JsonKey(name: 'tanggal_mulai', fromJson: dateFromJson) this.eventStartAlt, @JsonKey(name: 'venue') this.venue, @JsonKey(name: 'alamat') this.venueAlt});
  factory _EticketDetail.fromJson(Map<String, dynamic> json) => _$EticketDetailFromJson(json);

@override@JsonKey(name: 'ticket_code') final  String ticketCode;
@override@JsonKey(name: 'kode_tiket') final  String ticketCodeAlt;
@override@JsonKey(name: 'event_id', fromJson: idFromJson) final  String? eventId;
@override@JsonKey(name: 'event_name') final  String? eventName;
@override@JsonKey(name: 'nama_event') final  String? eventNameAlt;
@override@JsonKey(name: 'category_name') final  String? categoryName;
@override@JsonKey(name: 'nama_kategori') final  String? categoryNameAlt;
@override@JsonKey(name: 'category_id', fromJson: idFromJson) final  String? categoryId;
@override@JsonKey(name: 'owner_name') final  String? ownerName;
@override@JsonKey(name: 'pemegang_tiket') final  String? ownerNameAlt;
@override@JsonKey(name: 'status') final  String status;
@override@JsonKey(name: 'qr_secret') final  String? qrSecret;
@override@JsonKey(name: 'qr_code') final  String? qrCode;
@override@JsonKey(name: 'qr_data') final  String? qrData;
@override@JsonKey(name: 'used_at', fromJson: dateFromJson) final  DateTime? usedAt;
@override@JsonKey(name: 'created_at', fromJson: dateFromJson) final  DateTime? createdAt;
@override@JsonKey(name: 'event_start', fromJson: dateFromJson) final  DateTime? eventStart;
@override@JsonKey(name: 'tanggal_mulai', fromJson: dateFromJson) final  DateTime? eventStartAlt;
@override@JsonKey(name: 'venue') final  String? venue;
@override@JsonKey(name: 'alamat') final  String? venueAlt;

/// Create a copy of EticketDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EticketDetailCopyWith<_EticketDetail> get copyWith => __$EticketDetailCopyWithImpl<_EticketDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EticketDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EticketDetail&&(identical(other.ticketCode, ticketCode) || other.ticketCode == ticketCode)&&(identical(other.ticketCodeAlt, ticketCodeAlt) || other.ticketCodeAlt == ticketCodeAlt)&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.eventName, eventName) || other.eventName == eventName)&&(identical(other.eventNameAlt, eventNameAlt) || other.eventNameAlt == eventNameAlt)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.categoryNameAlt, categoryNameAlt) || other.categoryNameAlt == categoryNameAlt)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.ownerNameAlt, ownerNameAlt) || other.ownerNameAlt == ownerNameAlt)&&(identical(other.status, status) || other.status == status)&&(identical(other.qrSecret, qrSecret) || other.qrSecret == qrSecret)&&(identical(other.qrCode, qrCode) || other.qrCode == qrCode)&&(identical(other.qrData, qrData) || other.qrData == qrData)&&(identical(other.usedAt, usedAt) || other.usedAt == usedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.eventStart, eventStart) || other.eventStart == eventStart)&&(identical(other.eventStartAlt, eventStartAlt) || other.eventStartAlt == eventStartAlt)&&(identical(other.venue, venue) || other.venue == venue)&&(identical(other.venueAlt, venueAlt) || other.venueAlt == venueAlt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,ticketCode,ticketCodeAlt,eventId,eventName,eventNameAlt,categoryName,categoryNameAlt,categoryId,ownerName,ownerNameAlt,status,qrSecret,qrCode,qrData,usedAt,createdAt,eventStart,eventStartAlt,venue,venueAlt]);
}

@override
String toString() {
    return 'EticketDetail(ticketCode: $ticketCode, ticketCodeAlt: $ticketCodeAlt, eventId: $eventId, eventName: $eventName, eventNameAlt: $eventNameAlt, categoryName: $categoryName, categoryNameAlt: $categoryNameAlt, categoryId: $categoryId, ownerName: $ownerName, ownerNameAlt: $ownerNameAlt, status: $status, qrSecret: $qrSecret, qrCode: $qrCode, qrData: $qrData, usedAt: $usedAt, createdAt: $createdAt, eventStart: $eventStart, eventStartAlt: $eventStartAlt, venue: $venue, venueAlt: $venueAlt)';
}


}

/// @nodoc
abstract mixin class _$EticketDetailCopyWith<$Res> implements $EticketDetailCopyWith<$Res> {
  factory _$EticketDetailCopyWith(_EticketDetail value, $Res Function(_EticketDetail) _then) = __$EticketDetailCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ticket_code') String ticketCode,@JsonKey(name: 'kode_tiket') String ticketCodeAlt,@JsonKey(name: 'event_id', fromJson: idFromJson) String? eventId,@JsonKey(name: 'event_name') String? eventName,@JsonKey(name: 'nama_event') String? eventNameAlt,@JsonKey(name: 'category_name') String? categoryName,@JsonKey(name: 'nama_kategori') String? categoryNameAlt,@JsonKey(name: 'category_id', fromJson: idFromJson) String? categoryId,@JsonKey(name: 'owner_name') String? ownerName,@JsonKey(name: 'pemegang_tiket') String? ownerNameAlt,@JsonKey(name: 'status') String status,@JsonKey(name: 'qr_secret') String? qrSecret,@JsonKey(name: 'qr_code') String? qrCode,@JsonKey(name: 'qr_data') String? qrData,@JsonKey(name: 'used_at', fromJson: dateFromJson) DateTime? usedAt,@JsonKey(name: 'created_at', fromJson: dateFromJson) DateTime? createdAt,@JsonKey(name: 'event_start', fromJson: dateFromJson) DateTime? eventStart,@JsonKey(name: 'tanggal_mulai', fromJson: dateFromJson) DateTime? eventStartAlt,@JsonKey(name: 'venue') String? venue,@JsonKey(name: 'alamat') String? venueAlt
});




}
/// @nodoc
class __$EticketDetailCopyWithImpl<$Res>
    implements _$EticketDetailCopyWith<$Res> {
  __$EticketDetailCopyWithImpl(this._self, this._then);

  final _EticketDetail _self;
  final $Res Function(_EticketDetail) _then;

/// Create a copy of EticketDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ticketCode = null,Object? ticketCodeAlt = null,Object? eventId = freezed,Object? eventName = freezed,Object? eventNameAlt = freezed,Object? categoryName = freezed,Object? categoryNameAlt = freezed,Object? categoryId = freezed,Object? ownerName = freezed,Object? ownerNameAlt = freezed,Object? status = null,Object? qrSecret = freezed,Object? qrCode = freezed,Object? qrData = freezed,Object? usedAt = freezed,Object? createdAt = freezed,Object? eventStart = freezed,Object? eventStartAlt = freezed,Object? venue = freezed,Object? venueAlt = freezed,}) {
  return _then(_EticketDetail(
ticketCode: null == ticketCode ? _self.ticketCode : ticketCode // ignore: cast_nullable_to_non_nullable
as String,ticketCodeAlt: null == ticketCodeAlt ? _self.ticketCodeAlt : ticketCodeAlt // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,eventName: freezed == eventName ? _self.eventName : eventName // ignore: cast_nullable_to_non_nullable
as String?,eventNameAlt: freezed == eventNameAlt ? _self.eventNameAlt : eventNameAlt // ignore: cast_nullable_to_non_nullable
as String?,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,categoryNameAlt: freezed == categoryNameAlt ? _self.categoryNameAlt : categoryNameAlt // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as String?,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,ownerNameAlt: freezed == ownerNameAlt ? _self.ownerNameAlt : ownerNameAlt // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,qrSecret: freezed == qrSecret ? _self.qrSecret : qrSecret // ignore: cast_nullable_to_non_nullable
as String?,qrCode: freezed == qrCode ? _self.qrCode : qrCode // ignore: cast_nullable_to_non_nullable
as String?,qrData: freezed == qrData ? _self.qrData : qrData // ignore: cast_nullable_to_non_nullable
as String?,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,eventStart: freezed == eventStart ? _self.eventStart : eventStart // ignore: cast_nullable_to_non_nullable
as DateTime?,eventStartAlt: freezed == eventStartAlt ? _self.eventStartAlt : eventStartAlt // ignore: cast_nullable_to_non_nullable
as DateTime?,venue: freezed == venue ? _self.venue : venue // ignore: cast_nullable_to_non_nullable
as String?,venueAlt: freezed == venueAlt ? _self.venueAlt : venueAlt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
