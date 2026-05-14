// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorResponse {

 String get id; String get businessName; String get businessEmail; String get phone; String? get bankAccountNumber; String? get bankName; String get status; double get totalEarnings;
/// Create a copy of VendorResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VendorResponseCopyWith<VendorResponse> get copyWith => _$VendorResponseCopyWithImpl<VendorResponse>(this as VendorResponse, _$identity);

  /// Serializes this VendorResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VendorResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.businessEmail, businessEmail) || other.businessEmail == businessEmail)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalEarnings, totalEarnings) || other.totalEarnings == totalEarnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,businessName,businessEmail,phone,bankAccountNumber,bankName,status,totalEarnings);

@override
String toString() {
  return 'VendorResponse(id: $id, businessName: $businessName, businessEmail: $businessEmail, phone: $phone, bankAccountNumber: $bankAccountNumber, bankName: $bankName, status: $status, totalEarnings: $totalEarnings)';
}


}

/// @nodoc
abstract mixin class $VendorResponseCopyWith<$Res>  {
  factory $VendorResponseCopyWith(VendorResponse value, $Res Function(VendorResponse) _then) = _$VendorResponseCopyWithImpl;
@useResult
$Res call({
 String id, String businessName, String businessEmail, String phone, String? bankAccountNumber, String? bankName, String status, double totalEarnings
});




}
/// @nodoc
class _$VendorResponseCopyWithImpl<$Res>
    implements $VendorResponseCopyWith<$Res> {
  _$VendorResponseCopyWithImpl(this._self, this._then);

  final VendorResponse _self;
  final $Res Function(VendorResponse) _then;

/// Create a copy of VendorResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? businessName = null,Object? businessEmail = null,Object? phone = null,Object? bankAccountNumber = freezed,Object? bankName = freezed,Object? status = null,Object? totalEarnings = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,businessEmail: null == businessEmail ? _self.businessEmail : businessEmail // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,bankAccountNumber: freezed == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalEarnings: null == totalEarnings ? _self.totalEarnings : totalEarnings // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [VendorResponse].
extension VendorResponsePatterns on VendorResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VendorResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VendorResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VendorResponse value)  $default,){
final _that = this;
switch (_that) {
case _VendorResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VendorResponse value)?  $default,){
final _that = this;
switch (_that) {
case _VendorResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String businessName,  String businessEmail,  String phone,  String? bankAccountNumber,  String? bankName,  String status,  double totalEarnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VendorResponse() when $default != null:
return $default(_that.id,_that.businessName,_that.businessEmail,_that.phone,_that.bankAccountNumber,_that.bankName,_that.status,_that.totalEarnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String businessName,  String businessEmail,  String phone,  String? bankAccountNumber,  String? bankName,  String status,  double totalEarnings)  $default,) {final _that = this;
switch (_that) {
case _VendorResponse():
return $default(_that.id,_that.businessName,_that.businessEmail,_that.phone,_that.bankAccountNumber,_that.bankName,_that.status,_that.totalEarnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String businessName,  String businessEmail,  String phone,  String? bankAccountNumber,  String? bankName,  String status,  double totalEarnings)?  $default,) {final _that = this;
switch (_that) {
case _VendorResponse() when $default != null:
return $default(_that.id,_that.businessName,_that.businessEmail,_that.phone,_that.bankAccountNumber,_that.bankName,_that.status,_that.totalEarnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VendorResponse implements VendorResponse {
  const _VendorResponse({required this.id, required this.businessName, required this.businessEmail, required this.phone, this.bankAccountNumber, this.bankName, required this.status, required this.totalEarnings});
  factory _VendorResponse.fromJson(Map<String, dynamic> json) => _$VendorResponseFromJson(json);

@override final  String id;
@override final  String businessName;
@override final  String businessEmail;
@override final  String phone;
@override final  String? bankAccountNumber;
@override final  String? bankName;
@override final  String status;
@override final  double totalEarnings;

/// Create a copy of VendorResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VendorResponseCopyWith<_VendorResponse> get copyWith => __$VendorResponseCopyWithImpl<_VendorResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VendorResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VendorResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.businessEmail, businessEmail) || other.businessEmail == businessEmail)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalEarnings, totalEarnings) || other.totalEarnings == totalEarnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,businessName,businessEmail,phone,bankAccountNumber,bankName,status,totalEarnings);

@override
String toString() {
  return 'VendorResponse(id: $id, businessName: $businessName, businessEmail: $businessEmail, phone: $phone, bankAccountNumber: $bankAccountNumber, bankName: $bankName, status: $status, totalEarnings: $totalEarnings)';
}


}

/// @nodoc
abstract mixin class _$VendorResponseCopyWith<$Res> implements $VendorResponseCopyWith<$Res> {
  factory _$VendorResponseCopyWith(_VendorResponse value, $Res Function(_VendorResponse) _then) = __$VendorResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String businessName, String businessEmail, String phone, String? bankAccountNumber, String? bankName, String status, double totalEarnings
});




}
/// @nodoc
class __$VendorResponseCopyWithImpl<$Res>
    implements _$VendorResponseCopyWith<$Res> {
  __$VendorResponseCopyWithImpl(this._self, this._then);

  final _VendorResponse _self;
  final $Res Function(_VendorResponse) _then;

/// Create a copy of VendorResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? businessName = null,Object? businessEmail = null,Object? phone = null,Object? bankAccountNumber = freezed,Object? bankName = freezed,Object? status = null,Object? totalEarnings = null,}) {
  return _then(_VendorResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,businessEmail: null == businessEmail ? _self.businessEmail : businessEmail // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,bankAccountNumber: freezed == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalEarnings: null == totalEarnings ? _self.totalEarnings : totalEarnings // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PayoutResponse {

 int get id; double get amount; String get status; String get reference; String get processedAt;
/// Create a copy of PayoutResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayoutResponseCopyWith<PayoutResponse> get copyWith => _$PayoutResponseCopyWithImpl<PayoutResponse>(this as PayoutResponse, _$identity);

  /// Serializes this PayoutResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayoutResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.processedAt, processedAt) || other.processedAt == processedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,amount,status,reference,processedAt);

@override
String toString() {
  return 'PayoutResponse(id: $id, amount: $amount, status: $status, reference: $reference, processedAt: $processedAt)';
}


}

/// @nodoc
abstract mixin class $PayoutResponseCopyWith<$Res>  {
  factory $PayoutResponseCopyWith(PayoutResponse value, $Res Function(PayoutResponse) _then) = _$PayoutResponseCopyWithImpl;
@useResult
$Res call({
 int id, double amount, String status, String reference, String processedAt
});




}
/// @nodoc
class _$PayoutResponseCopyWithImpl<$Res>
    implements $PayoutResponseCopyWith<$Res> {
  _$PayoutResponseCopyWithImpl(this._self, this._then);

  final PayoutResponse _self;
  final $Res Function(PayoutResponse) _then;

/// Create a copy of PayoutResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? amount = null,Object? status = null,Object? reference = null,Object? processedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,processedAt: null == processedAt ? _self.processedAt : processedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PayoutResponse].
extension PayoutResponsePatterns on PayoutResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayoutResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayoutResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayoutResponse value)  $default,){
final _that = this;
switch (_that) {
case _PayoutResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayoutResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PayoutResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  double amount,  String status,  String reference,  String processedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayoutResponse() when $default != null:
return $default(_that.id,_that.amount,_that.status,_that.reference,_that.processedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  double amount,  String status,  String reference,  String processedAt)  $default,) {final _that = this;
switch (_that) {
case _PayoutResponse():
return $default(_that.id,_that.amount,_that.status,_that.reference,_that.processedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  double amount,  String status,  String reference,  String processedAt)?  $default,) {final _that = this;
switch (_that) {
case _PayoutResponse() when $default != null:
return $default(_that.id,_that.amount,_that.status,_that.reference,_that.processedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PayoutResponse implements PayoutResponse {
  const _PayoutResponse({required this.id, required this.amount, required this.status, required this.reference, required this.processedAt});
  factory _PayoutResponse.fromJson(Map<String, dynamic> json) => _$PayoutResponseFromJson(json);

@override final  int id;
@override final  double amount;
@override final  String status;
@override final  String reference;
@override final  String processedAt;

/// Create a copy of PayoutResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayoutResponseCopyWith<_PayoutResponse> get copyWith => __$PayoutResponseCopyWithImpl<_PayoutResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PayoutResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayoutResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.processedAt, processedAt) || other.processedAt == processedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,amount,status,reference,processedAt);

@override
String toString() {
  return 'PayoutResponse(id: $id, amount: $amount, status: $status, reference: $reference, processedAt: $processedAt)';
}


}

/// @nodoc
abstract mixin class _$PayoutResponseCopyWith<$Res> implements $PayoutResponseCopyWith<$Res> {
  factory _$PayoutResponseCopyWith(_PayoutResponse value, $Res Function(_PayoutResponse) _then) = __$PayoutResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, double amount, String status, String reference, String processedAt
});




}
/// @nodoc
class __$PayoutResponseCopyWithImpl<$Res>
    implements _$PayoutResponseCopyWith<$Res> {
  __$PayoutResponseCopyWithImpl(this._self, this._then);

  final _PayoutResponse _self;
  final $Res Function(_PayoutResponse) _then;

/// Create a copy of PayoutResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? amount = null,Object? status = null,Object? reference = null,Object? processedAt = null,}) {
  return _then(_PayoutResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,processedAt: null == processedAt ? _self.processedAt : processedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RevenueReportResponse {

 double get totalRevenue; double get totalCommissionPaid; double get totalPayoutReceived; List<MonthlyBreakdown> get breakdown;
/// Create a copy of RevenueReportResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RevenueReportResponseCopyWith<RevenueReportResponse> get copyWith => _$RevenueReportResponseCopyWithImpl<RevenueReportResponse>(this as RevenueReportResponse, _$identity);

  /// Serializes this RevenueReportResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RevenueReportResponse&&(identical(other.totalRevenue, totalRevenue) || other.totalRevenue == totalRevenue)&&(identical(other.totalCommissionPaid, totalCommissionPaid) || other.totalCommissionPaid == totalCommissionPaid)&&(identical(other.totalPayoutReceived, totalPayoutReceived) || other.totalPayoutReceived == totalPayoutReceived)&&const DeepCollectionEquality().equals(other.breakdown, breakdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRevenue,totalCommissionPaid,totalPayoutReceived,const DeepCollectionEquality().hash(breakdown));

@override
String toString() {
  return 'RevenueReportResponse(totalRevenue: $totalRevenue, totalCommissionPaid: $totalCommissionPaid, totalPayoutReceived: $totalPayoutReceived, breakdown: $breakdown)';
}


}

/// @nodoc
abstract mixin class $RevenueReportResponseCopyWith<$Res>  {
  factory $RevenueReportResponseCopyWith(RevenueReportResponse value, $Res Function(RevenueReportResponse) _then) = _$RevenueReportResponseCopyWithImpl;
@useResult
$Res call({
 double totalRevenue, double totalCommissionPaid, double totalPayoutReceived, List<MonthlyBreakdown> breakdown
});




}
/// @nodoc
class _$RevenueReportResponseCopyWithImpl<$Res>
    implements $RevenueReportResponseCopyWith<$Res> {
  _$RevenueReportResponseCopyWithImpl(this._self, this._then);

  final RevenueReportResponse _self;
  final $Res Function(RevenueReportResponse) _then;

/// Create a copy of RevenueReportResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalRevenue = null,Object? totalCommissionPaid = null,Object? totalPayoutReceived = null,Object? breakdown = null,}) {
  return _then(_self.copyWith(
totalRevenue: null == totalRevenue ? _self.totalRevenue : totalRevenue // ignore: cast_nullable_to_non_nullable
as double,totalCommissionPaid: null == totalCommissionPaid ? _self.totalCommissionPaid : totalCommissionPaid // ignore: cast_nullable_to_non_nullable
as double,totalPayoutReceived: null == totalPayoutReceived ? _self.totalPayoutReceived : totalPayoutReceived // ignore: cast_nullable_to_non_nullable
as double,breakdown: null == breakdown ? _self.breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as List<MonthlyBreakdown>,
  ));
}

}


/// Adds pattern-matching-related methods to [RevenueReportResponse].
extension RevenueReportResponsePatterns on RevenueReportResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RevenueReportResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RevenueReportResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RevenueReportResponse value)  $default,){
final _that = this;
switch (_that) {
case _RevenueReportResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RevenueReportResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RevenueReportResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double totalRevenue,  double totalCommissionPaid,  double totalPayoutReceived,  List<MonthlyBreakdown> breakdown)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RevenueReportResponse() when $default != null:
return $default(_that.totalRevenue,_that.totalCommissionPaid,_that.totalPayoutReceived,_that.breakdown);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double totalRevenue,  double totalCommissionPaid,  double totalPayoutReceived,  List<MonthlyBreakdown> breakdown)  $default,) {final _that = this;
switch (_that) {
case _RevenueReportResponse():
return $default(_that.totalRevenue,_that.totalCommissionPaid,_that.totalPayoutReceived,_that.breakdown);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double totalRevenue,  double totalCommissionPaid,  double totalPayoutReceived,  List<MonthlyBreakdown> breakdown)?  $default,) {final _that = this;
switch (_that) {
case _RevenueReportResponse() when $default != null:
return $default(_that.totalRevenue,_that.totalCommissionPaid,_that.totalPayoutReceived,_that.breakdown);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RevenueReportResponse implements RevenueReportResponse {
  const _RevenueReportResponse({required this.totalRevenue, required this.totalCommissionPaid, required this.totalPayoutReceived, required final  List<MonthlyBreakdown> breakdown}): _breakdown = breakdown;
  factory _RevenueReportResponse.fromJson(Map<String, dynamic> json) => _$RevenueReportResponseFromJson(json);

@override final  double totalRevenue;
@override final  double totalCommissionPaid;
@override final  double totalPayoutReceived;
 final  List<MonthlyBreakdown> _breakdown;
@override List<MonthlyBreakdown> get breakdown {
  if (_breakdown is EqualUnmodifiableListView) return _breakdown;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_breakdown);
}


/// Create a copy of RevenueReportResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RevenueReportResponseCopyWith<_RevenueReportResponse> get copyWith => __$RevenueReportResponseCopyWithImpl<_RevenueReportResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RevenueReportResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RevenueReportResponse&&(identical(other.totalRevenue, totalRevenue) || other.totalRevenue == totalRevenue)&&(identical(other.totalCommissionPaid, totalCommissionPaid) || other.totalCommissionPaid == totalCommissionPaid)&&(identical(other.totalPayoutReceived, totalPayoutReceived) || other.totalPayoutReceived == totalPayoutReceived)&&const DeepCollectionEquality().equals(other._breakdown, _breakdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRevenue,totalCommissionPaid,totalPayoutReceived,const DeepCollectionEquality().hash(_breakdown));

@override
String toString() {
  return 'RevenueReportResponse(totalRevenue: $totalRevenue, totalCommissionPaid: $totalCommissionPaid, totalPayoutReceived: $totalPayoutReceived, breakdown: $breakdown)';
}


}

/// @nodoc
abstract mixin class _$RevenueReportResponseCopyWith<$Res> implements $RevenueReportResponseCopyWith<$Res> {
  factory _$RevenueReportResponseCopyWith(_RevenueReportResponse value, $Res Function(_RevenueReportResponse) _then) = __$RevenueReportResponseCopyWithImpl;
@override @useResult
$Res call({
 double totalRevenue, double totalCommissionPaid, double totalPayoutReceived, List<MonthlyBreakdown> breakdown
});




}
/// @nodoc
class __$RevenueReportResponseCopyWithImpl<$Res>
    implements _$RevenueReportResponseCopyWith<$Res> {
  __$RevenueReportResponseCopyWithImpl(this._self, this._then);

  final _RevenueReportResponse _self;
  final $Res Function(_RevenueReportResponse) _then;

/// Create a copy of RevenueReportResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalRevenue = null,Object? totalCommissionPaid = null,Object? totalPayoutReceived = null,Object? breakdown = null,}) {
  return _then(_RevenueReportResponse(
totalRevenue: null == totalRevenue ? _self.totalRevenue : totalRevenue // ignore: cast_nullable_to_non_nullable
as double,totalCommissionPaid: null == totalCommissionPaid ? _self.totalCommissionPaid : totalCommissionPaid // ignore: cast_nullable_to_non_nullable
as double,totalPayoutReceived: null == totalPayoutReceived ? _self.totalPayoutReceived : totalPayoutReceived // ignore: cast_nullable_to_non_nullable
as double,breakdown: null == breakdown ? _self._breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as List<MonthlyBreakdown>,
  ));
}


}


/// @nodoc
mixin _$MonthlyBreakdown {

 String get month; double get revenue; double get commission; double get payout;
/// Create a copy of MonthlyBreakdown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyBreakdownCopyWith<MonthlyBreakdown> get copyWith => _$MonthlyBreakdownCopyWithImpl<MonthlyBreakdown>(this as MonthlyBreakdown, _$identity);

  /// Serializes this MonthlyBreakdown to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyBreakdown&&(identical(other.month, month) || other.month == month)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.commission, commission) || other.commission == commission)&&(identical(other.payout, payout) || other.payout == payout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,revenue,commission,payout);

@override
String toString() {
  return 'MonthlyBreakdown(month: $month, revenue: $revenue, commission: $commission, payout: $payout)';
}


}

/// @nodoc
abstract mixin class $MonthlyBreakdownCopyWith<$Res>  {
  factory $MonthlyBreakdownCopyWith(MonthlyBreakdown value, $Res Function(MonthlyBreakdown) _then) = _$MonthlyBreakdownCopyWithImpl;
@useResult
$Res call({
 String month, double revenue, double commission, double payout
});




}
/// @nodoc
class _$MonthlyBreakdownCopyWithImpl<$Res>
    implements $MonthlyBreakdownCopyWith<$Res> {
  _$MonthlyBreakdownCopyWithImpl(this._self, this._then);

  final MonthlyBreakdown _self;
  final $Res Function(MonthlyBreakdown) _then;

/// Create a copy of MonthlyBreakdown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? revenue = null,Object? commission = null,Object? payout = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as double,commission: null == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as double,payout: null == payout ? _self.payout : payout // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthlyBreakdown].
extension MonthlyBreakdownPatterns on MonthlyBreakdown {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyBreakdown value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyBreakdown() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyBreakdown value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyBreakdown():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyBreakdown value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyBreakdown() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month,  double revenue,  double commission,  double payout)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyBreakdown() when $default != null:
return $default(_that.month,_that.revenue,_that.commission,_that.payout);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month,  double revenue,  double commission,  double payout)  $default,) {final _that = this;
switch (_that) {
case _MonthlyBreakdown():
return $default(_that.month,_that.revenue,_that.commission,_that.payout);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month,  double revenue,  double commission,  double payout)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyBreakdown() when $default != null:
return $default(_that.month,_that.revenue,_that.commission,_that.payout);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MonthlyBreakdown implements MonthlyBreakdown {
  const _MonthlyBreakdown({required this.month, required this.revenue, required this.commission, required this.payout});
  factory _MonthlyBreakdown.fromJson(Map<String, dynamic> json) => _$MonthlyBreakdownFromJson(json);

@override final  String month;
@override final  double revenue;
@override final  double commission;
@override final  double payout;

/// Create a copy of MonthlyBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyBreakdownCopyWith<_MonthlyBreakdown> get copyWith => __$MonthlyBreakdownCopyWithImpl<_MonthlyBreakdown>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MonthlyBreakdownToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyBreakdown&&(identical(other.month, month) || other.month == month)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.commission, commission) || other.commission == commission)&&(identical(other.payout, payout) || other.payout == payout));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,month,revenue,commission,payout);

@override
String toString() {
  return 'MonthlyBreakdown(month: $month, revenue: $revenue, commission: $commission, payout: $payout)';
}


}

/// @nodoc
abstract mixin class _$MonthlyBreakdownCopyWith<$Res> implements $MonthlyBreakdownCopyWith<$Res> {
  factory _$MonthlyBreakdownCopyWith(_MonthlyBreakdown value, $Res Function(_MonthlyBreakdown) _then) = __$MonthlyBreakdownCopyWithImpl;
@override @useResult
$Res call({
 String month, double revenue, double commission, double payout
});




}
/// @nodoc
class __$MonthlyBreakdownCopyWithImpl<$Res>
    implements _$MonthlyBreakdownCopyWith<$Res> {
  __$MonthlyBreakdownCopyWithImpl(this._self, this._then);

  final _MonthlyBreakdown _self;
  final $Res Function(_MonthlyBreakdown) _then;

/// Create a copy of MonthlyBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? revenue = null,Object? commission = null,Object? payout = null,}) {
  return _then(_MonthlyBreakdown(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as double,commission: null == commission ? _self.commission : commission // ignore: cast_nullable_to_non_nullable
as double,payout: null == payout ? _self.payout : payout // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$OrderItemResponse {

 int get id; int get productId; String get productName; String? get sku; int get quantity; double get unitPrice; String get itemStatus; String? get shippedAt; String? get deliveredAt;
/// Create a copy of OrderItemResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemResponseCopyWith<OrderItemResponse> get copyWith => _$OrderItemResponseCopyWithImpl<OrderItemResponse>(this as OrderItemResponse, _$identity);

  /// Serializes this OrderItemResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItemResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.itemStatus, itemStatus) || other.itemStatus == itemStatus)&&(identical(other.shippedAt, shippedAt) || other.shippedAt == shippedAt)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,productName,sku,quantity,unitPrice,itemStatus,shippedAt,deliveredAt);

@override
String toString() {
  return 'OrderItemResponse(id: $id, productId: $productId, productName: $productName, sku: $sku, quantity: $quantity, unitPrice: $unitPrice, itemStatus: $itemStatus, shippedAt: $shippedAt, deliveredAt: $deliveredAt)';
}


}

/// @nodoc
abstract mixin class $OrderItemResponseCopyWith<$Res>  {
  factory $OrderItemResponseCopyWith(OrderItemResponse value, $Res Function(OrderItemResponse) _then) = _$OrderItemResponseCopyWithImpl;
@useResult
$Res call({
 int id, int productId, String productName, String? sku, int quantity, double unitPrice, String itemStatus, String? shippedAt, String? deliveredAt
});




}
/// @nodoc
class _$OrderItemResponseCopyWithImpl<$Res>
    implements $OrderItemResponseCopyWith<$Res> {
  _$OrderItemResponseCopyWithImpl(this._self, this._then);

  final OrderItemResponse _self;
  final $Res Function(OrderItemResponse) _then;

/// Create a copy of OrderItemResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? productId = null,Object? productName = null,Object? sku = freezed,Object? quantity = null,Object? unitPrice = null,Object? itemStatus = null,Object? shippedAt = freezed,Object? deliveredAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,itemStatus: null == itemStatus ? _self.itemStatus : itemStatus // ignore: cast_nullable_to_non_nullable
as String,shippedAt: freezed == shippedAt ? _self.shippedAt : shippedAt // ignore: cast_nullable_to_non_nullable
as String?,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderItemResponse].
extension OrderItemResponsePatterns on OrderItemResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItemResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItemResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItemResponse value)  $default,){
final _that = this;
switch (_that) {
case _OrderItemResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItemResponse value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItemResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int productId,  String productName,  String? sku,  int quantity,  double unitPrice,  String itemStatus,  String? shippedAt,  String? deliveredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItemResponse() when $default != null:
return $default(_that.id,_that.productId,_that.productName,_that.sku,_that.quantity,_that.unitPrice,_that.itemStatus,_that.shippedAt,_that.deliveredAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int productId,  String productName,  String? sku,  int quantity,  double unitPrice,  String itemStatus,  String? shippedAt,  String? deliveredAt)  $default,) {final _that = this;
switch (_that) {
case _OrderItemResponse():
return $default(_that.id,_that.productId,_that.productName,_that.sku,_that.quantity,_that.unitPrice,_that.itemStatus,_that.shippedAt,_that.deliveredAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int productId,  String productName,  String? sku,  int quantity,  double unitPrice,  String itemStatus,  String? shippedAt,  String? deliveredAt)?  $default,) {final _that = this;
switch (_that) {
case _OrderItemResponse() when $default != null:
return $default(_that.id,_that.productId,_that.productName,_that.sku,_that.quantity,_that.unitPrice,_that.itemStatus,_that.shippedAt,_that.deliveredAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItemResponse implements OrderItemResponse {
  const _OrderItemResponse({required this.id, required this.productId, required this.productName, this.sku, required this.quantity, required this.unitPrice, required this.itemStatus, this.shippedAt, this.deliveredAt});
  factory _OrderItemResponse.fromJson(Map<String, dynamic> json) => _$OrderItemResponseFromJson(json);

@override final  int id;
@override final  int productId;
@override final  String productName;
@override final  String? sku;
@override final  int quantity;
@override final  double unitPrice;
@override final  String itemStatus;
@override final  String? shippedAt;
@override final  String? deliveredAt;

/// Create a copy of OrderItemResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemResponseCopyWith<_OrderItemResponse> get copyWith => __$OrderItemResponseCopyWithImpl<_OrderItemResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItemResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unitPrice, unitPrice) || other.unitPrice == unitPrice)&&(identical(other.itemStatus, itemStatus) || other.itemStatus == itemStatus)&&(identical(other.shippedAt, shippedAt) || other.shippedAt == shippedAt)&&(identical(other.deliveredAt, deliveredAt) || other.deliveredAt == deliveredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,productName,sku,quantity,unitPrice,itemStatus,shippedAt,deliveredAt);

@override
String toString() {
  return 'OrderItemResponse(id: $id, productId: $productId, productName: $productName, sku: $sku, quantity: $quantity, unitPrice: $unitPrice, itemStatus: $itemStatus, shippedAt: $shippedAt, deliveredAt: $deliveredAt)';
}


}

/// @nodoc
abstract mixin class _$OrderItemResponseCopyWith<$Res> implements $OrderItemResponseCopyWith<$Res> {
  factory _$OrderItemResponseCopyWith(_OrderItemResponse value, $Res Function(_OrderItemResponse) _then) = __$OrderItemResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, int productId, String productName, String? sku, int quantity, double unitPrice, String itemStatus, String? shippedAt, String? deliveredAt
});




}
/// @nodoc
class __$OrderItemResponseCopyWithImpl<$Res>
    implements _$OrderItemResponseCopyWith<$Res> {
  __$OrderItemResponseCopyWithImpl(this._self, this._then);

  final _OrderItemResponse _self;
  final $Res Function(_OrderItemResponse) _then;

/// Create a copy of OrderItemResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? productId = null,Object? productName = null,Object? sku = freezed,Object? quantity = null,Object? unitPrice = null,Object? itemStatus = null,Object? shippedAt = freezed,Object? deliveredAt = freezed,}) {
  return _then(_OrderItemResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,productName: null == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String,sku: freezed == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,unitPrice: null == unitPrice ? _self.unitPrice : unitPrice // ignore: cast_nullable_to_non_nullable
as double,itemStatus: null == itemStatus ? _self.itemStatus : itemStatus // ignore: cast_nullable_to_non_nullable
as String,shippedAt: freezed == shippedAt ? _self.shippedAt : shippedAt // ignore: cast_nullable_to_non_nullable
as String?,deliveredAt: freezed == deliveredAt ? _self.deliveredAt : deliveredAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$UpdateVendorProfileRequest {

 String get businessName; String get phone; String get bankAccountNumber; String get bankName;
/// Create a copy of UpdateVendorProfileRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateVendorProfileRequestCopyWith<UpdateVendorProfileRequest> get copyWith => _$UpdateVendorProfileRequestCopyWithImpl<UpdateVendorProfileRequest>(this as UpdateVendorProfileRequest, _$identity);

  /// Serializes this UpdateVendorProfileRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateVendorProfileRequest&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber)&&(identical(other.bankName, bankName) || other.bankName == bankName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessName,phone,bankAccountNumber,bankName);

@override
String toString() {
  return 'UpdateVendorProfileRequest(businessName: $businessName, phone: $phone, bankAccountNumber: $bankAccountNumber, bankName: $bankName)';
}


}

/// @nodoc
abstract mixin class $UpdateVendorProfileRequestCopyWith<$Res>  {
  factory $UpdateVendorProfileRequestCopyWith(UpdateVendorProfileRequest value, $Res Function(UpdateVendorProfileRequest) _then) = _$UpdateVendorProfileRequestCopyWithImpl;
@useResult
$Res call({
 String businessName, String phone, String bankAccountNumber, String bankName
});




}
/// @nodoc
class _$UpdateVendorProfileRequestCopyWithImpl<$Res>
    implements $UpdateVendorProfileRequestCopyWith<$Res> {
  _$UpdateVendorProfileRequestCopyWithImpl(this._self, this._then);

  final UpdateVendorProfileRequest _self;
  final $Res Function(UpdateVendorProfileRequest) _then;

/// Create a copy of UpdateVendorProfileRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? businessName = null,Object? phone = null,Object? bankAccountNumber = null,Object? bankName = null,}) {
  return _then(_self.copyWith(
businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,bankAccountNumber: null == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateVendorProfileRequest].
extension UpdateVendorProfileRequestPatterns on UpdateVendorProfileRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateVendorProfileRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateVendorProfileRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateVendorProfileRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateVendorProfileRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateVendorProfileRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateVendorProfileRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String businessName,  String phone,  String bankAccountNumber,  String bankName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateVendorProfileRequest() when $default != null:
return $default(_that.businessName,_that.phone,_that.bankAccountNumber,_that.bankName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String businessName,  String phone,  String bankAccountNumber,  String bankName)  $default,) {final _that = this;
switch (_that) {
case _UpdateVendorProfileRequest():
return $default(_that.businessName,_that.phone,_that.bankAccountNumber,_that.bankName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String businessName,  String phone,  String bankAccountNumber,  String bankName)?  $default,) {final _that = this;
switch (_that) {
case _UpdateVendorProfileRequest() when $default != null:
return $default(_that.businessName,_that.phone,_that.bankAccountNumber,_that.bankName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateVendorProfileRequest implements UpdateVendorProfileRequest {
  const _UpdateVendorProfileRequest({required this.businessName, required this.phone, required this.bankAccountNumber, required this.bankName});
  factory _UpdateVendorProfileRequest.fromJson(Map<String, dynamic> json) => _$UpdateVendorProfileRequestFromJson(json);

@override final  String businessName;
@override final  String phone;
@override final  String bankAccountNumber;
@override final  String bankName;

/// Create a copy of UpdateVendorProfileRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateVendorProfileRequestCopyWith<_UpdateVendorProfileRequest> get copyWith => __$UpdateVendorProfileRequestCopyWithImpl<_UpdateVendorProfileRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateVendorProfileRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateVendorProfileRequest&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber)&&(identical(other.bankName, bankName) || other.bankName == bankName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,businessName,phone,bankAccountNumber,bankName);

@override
String toString() {
  return 'UpdateVendorProfileRequest(businessName: $businessName, phone: $phone, bankAccountNumber: $bankAccountNumber, bankName: $bankName)';
}


}

/// @nodoc
abstract mixin class _$UpdateVendorProfileRequestCopyWith<$Res> implements $UpdateVendorProfileRequestCopyWith<$Res> {
  factory _$UpdateVendorProfileRequestCopyWith(_UpdateVendorProfileRequest value, $Res Function(_UpdateVendorProfileRequest) _then) = __$UpdateVendorProfileRequestCopyWithImpl;
@override @useResult
$Res call({
 String businessName, String phone, String bankAccountNumber, String bankName
});




}
/// @nodoc
class __$UpdateVendorProfileRequestCopyWithImpl<$Res>
    implements _$UpdateVendorProfileRequestCopyWith<$Res> {
  __$UpdateVendorProfileRequestCopyWithImpl(this._self, this._then);

  final _UpdateVendorProfileRequest _self;
  final $Res Function(_UpdateVendorProfileRequest) _then;

/// Create a copy of UpdateVendorProfileRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? businessName = null,Object? phone = null,Object? bankAccountNumber = null,Object? bankName = null,}) {
  return _then(_UpdateVendorProfileRequest(
businessName: null == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,bankAccountNumber: null == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String,bankName: null == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
