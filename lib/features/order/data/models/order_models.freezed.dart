// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderResponse {

 int get id; String get customerEmail; String get status; double get subtotal; double get platformCommission; double get vendorEarnings; double get shippingFee; double get total; List<OrderItemResponse> get items; ShippingInfoResponse? get shippingInfo;
/// Create a copy of OrderResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderResponseCopyWith<OrderResponse> get copyWith => _$OrderResponseCopyWithImpl<OrderResponse>(this as OrderResponse, _$identity);

  /// Serializes this OrderResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.customerEmail, customerEmail) || other.customerEmail == customerEmail)&&(identical(other.status, status) || other.status == status)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.platformCommission, platformCommission) || other.platformCommission == platformCommission)&&(identical(other.vendorEarnings, vendorEarnings) || other.vendorEarnings == vendorEarnings)&&(identical(other.shippingFee, shippingFee) || other.shippingFee == shippingFee)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.shippingInfo, shippingInfo) || other.shippingInfo == shippingInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerEmail,status,subtotal,platformCommission,vendorEarnings,shippingFee,total,const DeepCollectionEquality().hash(items),shippingInfo);

@override
String toString() {
  return 'OrderResponse(id: $id, customerEmail: $customerEmail, status: $status, subtotal: $subtotal, platformCommission: $platformCommission, vendorEarnings: $vendorEarnings, shippingFee: $shippingFee, total: $total, items: $items, shippingInfo: $shippingInfo)';
}


}

/// @nodoc
abstract mixin class $OrderResponseCopyWith<$Res>  {
  factory $OrderResponseCopyWith(OrderResponse value, $Res Function(OrderResponse) _then) = _$OrderResponseCopyWithImpl;
@useResult
$Res call({
 int id, String customerEmail, String status, double subtotal, double platformCommission, double vendorEarnings, double shippingFee, double total, List<OrderItemResponse> items, ShippingInfoResponse? shippingInfo
});


$ShippingInfoResponseCopyWith<$Res>? get shippingInfo;

}
/// @nodoc
class _$OrderResponseCopyWithImpl<$Res>
    implements $OrderResponseCopyWith<$Res> {
  _$OrderResponseCopyWithImpl(this._self, this._then);

  final OrderResponse _self;
  final $Res Function(OrderResponse) _then;

/// Create a copy of OrderResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? customerEmail = null,Object? status = null,Object? subtotal = null,Object? platformCommission = null,Object? vendorEarnings = null,Object? shippingFee = null,Object? total = null,Object? items = null,Object? shippingInfo = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,customerEmail: null == customerEmail ? _self.customerEmail : customerEmail // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,platformCommission: null == platformCommission ? _self.platformCommission : platformCommission // ignore: cast_nullable_to_non_nullable
as double,vendorEarnings: null == vendorEarnings ? _self.vendorEarnings : vendorEarnings // ignore: cast_nullable_to_non_nullable
as double,shippingFee: null == shippingFee ? _self.shippingFee : shippingFee // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemResponse>,shippingInfo: freezed == shippingInfo ? _self.shippingInfo : shippingInfo // ignore: cast_nullable_to_non_nullable
as ShippingInfoResponse?,
  ));
}
/// Create a copy of OrderResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShippingInfoResponseCopyWith<$Res>? get shippingInfo {
    if (_self.shippingInfo == null) {
    return null;
  }

  return $ShippingInfoResponseCopyWith<$Res>(_self.shippingInfo!, (value) {
    return _then(_self.copyWith(shippingInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderResponse].
extension OrderResponsePatterns on OrderResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrderResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrderResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String customerEmail,  String status,  double subtotal,  double platformCommission,  double vendorEarnings,  double shippingFee,  double total,  List<OrderItemResponse> items,  ShippingInfoResponse? shippingInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderResponse() when $default != null:
return $default(_that.id,_that.customerEmail,_that.status,_that.subtotal,_that.platformCommission,_that.vendorEarnings,_that.shippingFee,_that.total,_that.items,_that.shippingInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String customerEmail,  String status,  double subtotal,  double platformCommission,  double vendorEarnings,  double shippingFee,  double total,  List<OrderItemResponse> items,  ShippingInfoResponse? shippingInfo)  $default,) {final _that = this;
switch (_that) {
case _OrderResponse():
return $default(_that.id,_that.customerEmail,_that.status,_that.subtotal,_that.platformCommission,_that.vendorEarnings,_that.shippingFee,_that.total,_that.items,_that.shippingInfo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String customerEmail,  String status,  double subtotal,  double platformCommission,  double vendorEarnings,  double shippingFee,  double total,  List<OrderItemResponse> items,  ShippingInfoResponse? shippingInfo)?  $default,) {final _that = this;
switch (_that) {
case _OrderResponse() when $default != null:
return $default(_that.id,_that.customerEmail,_that.status,_that.subtotal,_that.platformCommission,_that.vendorEarnings,_that.shippingFee,_that.total,_that.items,_that.shippingInfo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderResponse implements OrderResponse {
  const _OrderResponse({required this.id, required this.customerEmail, required this.status, required this.subtotal, required this.platformCommission, required this.vendorEarnings, required this.shippingFee, required this.total, required final  List<OrderItemResponse> items, this.shippingInfo}): _items = items;
  factory _OrderResponse.fromJson(Map<String, dynamic> json) => _$OrderResponseFromJson(json);

@override final  int id;
@override final  String customerEmail;
@override final  String status;
@override final  double subtotal;
@override final  double platformCommission;
@override final  double vendorEarnings;
@override final  double shippingFee;
@override final  double total;
 final  List<OrderItemResponse> _items;
@override List<OrderItemResponse> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  ShippingInfoResponse? shippingInfo;

/// Create a copy of OrderResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderResponseCopyWith<_OrderResponse> get copyWith => __$OrderResponseCopyWithImpl<_OrderResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.customerEmail, customerEmail) || other.customerEmail == customerEmail)&&(identical(other.status, status) || other.status == status)&&(identical(other.subtotal, subtotal) || other.subtotal == subtotal)&&(identical(other.platformCommission, platformCommission) || other.platformCommission == platformCommission)&&(identical(other.vendorEarnings, vendorEarnings) || other.vendorEarnings == vendorEarnings)&&(identical(other.shippingFee, shippingFee) || other.shippingFee == shippingFee)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.shippingInfo, shippingInfo) || other.shippingInfo == shippingInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,customerEmail,status,subtotal,platformCommission,vendorEarnings,shippingFee,total,const DeepCollectionEquality().hash(_items),shippingInfo);

@override
String toString() {
  return 'OrderResponse(id: $id, customerEmail: $customerEmail, status: $status, subtotal: $subtotal, platformCommission: $platformCommission, vendorEarnings: $vendorEarnings, shippingFee: $shippingFee, total: $total, items: $items, shippingInfo: $shippingInfo)';
}


}

/// @nodoc
abstract mixin class _$OrderResponseCopyWith<$Res> implements $OrderResponseCopyWith<$Res> {
  factory _$OrderResponseCopyWith(_OrderResponse value, $Res Function(_OrderResponse) _then) = __$OrderResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, String customerEmail, String status, double subtotal, double platformCommission, double vendorEarnings, double shippingFee, double total, List<OrderItemResponse> items, ShippingInfoResponse? shippingInfo
});


@override $ShippingInfoResponseCopyWith<$Res>? get shippingInfo;

}
/// @nodoc
class __$OrderResponseCopyWithImpl<$Res>
    implements _$OrderResponseCopyWith<$Res> {
  __$OrderResponseCopyWithImpl(this._self, this._then);

  final _OrderResponse _self;
  final $Res Function(_OrderResponse) _then;

/// Create a copy of OrderResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? customerEmail = null,Object? status = null,Object? subtotal = null,Object? platformCommission = null,Object? vendorEarnings = null,Object? shippingFee = null,Object? total = null,Object? items = null,Object? shippingInfo = freezed,}) {
  return _then(_OrderResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,customerEmail: null == customerEmail ? _self.customerEmail : customerEmail // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,subtotal: null == subtotal ? _self.subtotal : subtotal // ignore: cast_nullable_to_non_nullable
as double,platformCommission: null == platformCommission ? _self.platformCommission : platformCommission // ignore: cast_nullable_to_non_nullable
as double,vendorEarnings: null == vendorEarnings ? _self.vendorEarnings : vendorEarnings // ignore: cast_nullable_to_non_nullable
as double,shippingFee: null == shippingFee ? _self.shippingFee : shippingFee // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItemResponse>,shippingInfo: freezed == shippingInfo ? _self.shippingInfo : shippingInfo // ignore: cast_nullable_to_non_nullable
as ShippingInfoResponse?,
  ));
}

/// Create a copy of OrderResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShippingInfoResponseCopyWith<$Res>? get shippingInfo {
    if (_self.shippingInfo == null) {
    return null;
  }

  return $ShippingInfoResponseCopyWith<$Res>(_self.shippingInfo!, (value) {
    return _then(_self.copyWith(shippingInfo: value));
  });
}
}


/// @nodoc
mixin _$ShippingInfoResponse {

 String? get recipientName; String? get address; String? get city; String? get state; String? get postalCode; String? get trackingNumber; String? get courier; String? get estimatedDeliveryAt; String? get actualDeliveryAt;
/// Create a copy of ShippingInfoResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShippingInfoResponseCopyWith<ShippingInfoResponse> get copyWith => _$ShippingInfoResponseCopyWithImpl<ShippingInfoResponse>(this as ShippingInfoResponse, _$identity);

  /// Serializes this ShippingInfoResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShippingInfoResponse&&(identical(other.recipientName, recipientName) || other.recipientName == recipientName)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.trackingNumber, trackingNumber) || other.trackingNumber == trackingNumber)&&(identical(other.courier, courier) || other.courier == courier)&&(identical(other.estimatedDeliveryAt, estimatedDeliveryAt) || other.estimatedDeliveryAt == estimatedDeliveryAt)&&(identical(other.actualDeliveryAt, actualDeliveryAt) || other.actualDeliveryAt == actualDeliveryAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,recipientName,address,city,state,postalCode,trackingNumber,courier,estimatedDeliveryAt,actualDeliveryAt);

@override
String toString() {
  return 'ShippingInfoResponse(recipientName: $recipientName, address: $address, city: $city, state: $state, postalCode: $postalCode, trackingNumber: $trackingNumber, courier: $courier, estimatedDeliveryAt: $estimatedDeliveryAt, actualDeliveryAt: $actualDeliveryAt)';
}


}

/// @nodoc
abstract mixin class $ShippingInfoResponseCopyWith<$Res>  {
  factory $ShippingInfoResponseCopyWith(ShippingInfoResponse value, $Res Function(ShippingInfoResponse) _then) = _$ShippingInfoResponseCopyWithImpl;
@useResult
$Res call({
 String? recipientName, String? address, String? city, String? state, String? postalCode, String? trackingNumber, String? courier, String? estimatedDeliveryAt, String? actualDeliveryAt
});




}
/// @nodoc
class _$ShippingInfoResponseCopyWithImpl<$Res>
    implements $ShippingInfoResponseCopyWith<$Res> {
  _$ShippingInfoResponseCopyWithImpl(this._self, this._then);

  final ShippingInfoResponse _self;
  final $Res Function(ShippingInfoResponse) _then;

/// Create a copy of ShippingInfoResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recipientName = freezed,Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? postalCode = freezed,Object? trackingNumber = freezed,Object? courier = freezed,Object? estimatedDeliveryAt = freezed,Object? actualDeliveryAt = freezed,}) {
  return _then(_self.copyWith(
recipientName: freezed == recipientName ? _self.recipientName : recipientName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,trackingNumber: freezed == trackingNumber ? _self.trackingNumber : trackingNumber // ignore: cast_nullable_to_non_nullable
as String?,courier: freezed == courier ? _self.courier : courier // ignore: cast_nullable_to_non_nullable
as String?,estimatedDeliveryAt: freezed == estimatedDeliveryAt ? _self.estimatedDeliveryAt : estimatedDeliveryAt // ignore: cast_nullable_to_non_nullable
as String?,actualDeliveryAt: freezed == actualDeliveryAt ? _self.actualDeliveryAt : actualDeliveryAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShippingInfoResponse].
extension ShippingInfoResponsePatterns on ShippingInfoResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShippingInfoResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShippingInfoResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShippingInfoResponse value)  $default,){
final _that = this;
switch (_that) {
case _ShippingInfoResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShippingInfoResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ShippingInfoResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? recipientName,  String? address,  String? city,  String? state,  String? postalCode,  String? trackingNumber,  String? courier,  String? estimatedDeliveryAt,  String? actualDeliveryAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShippingInfoResponse() when $default != null:
return $default(_that.recipientName,_that.address,_that.city,_that.state,_that.postalCode,_that.trackingNumber,_that.courier,_that.estimatedDeliveryAt,_that.actualDeliveryAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? recipientName,  String? address,  String? city,  String? state,  String? postalCode,  String? trackingNumber,  String? courier,  String? estimatedDeliveryAt,  String? actualDeliveryAt)  $default,) {final _that = this;
switch (_that) {
case _ShippingInfoResponse():
return $default(_that.recipientName,_that.address,_that.city,_that.state,_that.postalCode,_that.trackingNumber,_that.courier,_that.estimatedDeliveryAt,_that.actualDeliveryAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? recipientName,  String? address,  String? city,  String? state,  String? postalCode,  String? trackingNumber,  String? courier,  String? estimatedDeliveryAt,  String? actualDeliveryAt)?  $default,) {final _that = this;
switch (_that) {
case _ShippingInfoResponse() when $default != null:
return $default(_that.recipientName,_that.address,_that.city,_that.state,_that.postalCode,_that.trackingNumber,_that.courier,_that.estimatedDeliveryAt,_that.actualDeliveryAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShippingInfoResponse implements ShippingInfoResponse {
  const _ShippingInfoResponse({this.recipientName, this.address, this.city, this.state, this.postalCode, this.trackingNumber, this.courier, this.estimatedDeliveryAt, this.actualDeliveryAt});
  factory _ShippingInfoResponse.fromJson(Map<String, dynamic> json) => _$ShippingInfoResponseFromJson(json);

@override final  String? recipientName;
@override final  String? address;
@override final  String? city;
@override final  String? state;
@override final  String? postalCode;
@override final  String? trackingNumber;
@override final  String? courier;
@override final  String? estimatedDeliveryAt;
@override final  String? actualDeliveryAt;

/// Create a copy of ShippingInfoResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShippingInfoResponseCopyWith<_ShippingInfoResponse> get copyWith => __$ShippingInfoResponseCopyWithImpl<_ShippingInfoResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShippingInfoResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShippingInfoResponse&&(identical(other.recipientName, recipientName) || other.recipientName == recipientName)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.postalCode, postalCode) || other.postalCode == postalCode)&&(identical(other.trackingNumber, trackingNumber) || other.trackingNumber == trackingNumber)&&(identical(other.courier, courier) || other.courier == courier)&&(identical(other.estimatedDeliveryAt, estimatedDeliveryAt) || other.estimatedDeliveryAt == estimatedDeliveryAt)&&(identical(other.actualDeliveryAt, actualDeliveryAt) || other.actualDeliveryAt == actualDeliveryAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,recipientName,address,city,state,postalCode,trackingNumber,courier,estimatedDeliveryAt,actualDeliveryAt);

@override
String toString() {
  return 'ShippingInfoResponse(recipientName: $recipientName, address: $address, city: $city, state: $state, postalCode: $postalCode, trackingNumber: $trackingNumber, courier: $courier, estimatedDeliveryAt: $estimatedDeliveryAt, actualDeliveryAt: $actualDeliveryAt)';
}


}

/// @nodoc
abstract mixin class _$ShippingInfoResponseCopyWith<$Res> implements $ShippingInfoResponseCopyWith<$Res> {
  factory _$ShippingInfoResponseCopyWith(_ShippingInfoResponse value, $Res Function(_ShippingInfoResponse) _then) = __$ShippingInfoResponseCopyWithImpl;
@override @useResult
$Res call({
 String? recipientName, String? address, String? city, String? state, String? postalCode, String? trackingNumber, String? courier, String? estimatedDeliveryAt, String? actualDeliveryAt
});




}
/// @nodoc
class __$ShippingInfoResponseCopyWithImpl<$Res>
    implements _$ShippingInfoResponseCopyWith<$Res> {
  __$ShippingInfoResponseCopyWithImpl(this._self, this._then);

  final _ShippingInfoResponse _self;
  final $Res Function(_ShippingInfoResponse) _then;

/// Create a copy of ShippingInfoResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recipientName = freezed,Object? address = freezed,Object? city = freezed,Object? state = freezed,Object? postalCode = freezed,Object? trackingNumber = freezed,Object? courier = freezed,Object? estimatedDeliveryAt = freezed,Object? actualDeliveryAt = freezed,}) {
  return _then(_ShippingInfoResponse(
recipientName: freezed == recipientName ? _self.recipientName : recipientName // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,postalCode: freezed == postalCode ? _self.postalCode : postalCode // ignore: cast_nullable_to_non_nullable
as String?,trackingNumber: freezed == trackingNumber ? _self.trackingNumber : trackingNumber // ignore: cast_nullable_to_non_nullable
as String?,courier: freezed == courier ? _self.courier : courier // ignore: cast_nullable_to_non_nullable
as String?,estimatedDeliveryAt: freezed == estimatedDeliveryAt ? _self.estimatedDeliveryAt : estimatedDeliveryAt // ignore: cast_nullable_to_non_nullable
as String?,actualDeliveryAt: freezed == actualDeliveryAt ? _self.actualDeliveryAt : actualDeliveryAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
