// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProfileResponse {

 String get id; String get name; String get email; String get accountType;@JsonKey(name: 'verified') bool get isVerified; VendorProfile? get vendorProfile;
/// Create a copy of UserProfileResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileResponseCopyWith<UserProfileResponse> get copyWith => _$UserProfileResponseCopyWithImpl<UserProfileResponse>(this as UserProfileResponse, _$identity);

  /// Serializes this UserProfileResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfileResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.accountType, accountType) || other.accountType == accountType)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.vendorProfile, vendorProfile) || other.vendorProfile == vendorProfile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,accountType,isVerified,vendorProfile);

@override
String toString() {
  return 'UserProfileResponse(id: $id, name: $name, email: $email, accountType: $accountType, isVerified: $isVerified, vendorProfile: $vendorProfile)';
}


}

/// @nodoc
abstract mixin class $UserProfileResponseCopyWith<$Res>  {
  factory $UserProfileResponseCopyWith(UserProfileResponse value, $Res Function(UserProfileResponse) _then) = _$UserProfileResponseCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, String accountType,@JsonKey(name: 'verified') bool isVerified, VendorProfile? vendorProfile
});


$VendorProfileCopyWith<$Res>? get vendorProfile;

}
/// @nodoc
class _$UserProfileResponseCopyWithImpl<$Res>
    implements $UserProfileResponseCopyWith<$Res> {
  _$UserProfileResponseCopyWithImpl(this._self, this._then);

  final UserProfileResponse _self;
  final $Res Function(UserProfileResponse) _then;

/// Create a copy of UserProfileResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? accountType = null,Object? isVerified = null,Object? vendorProfile = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,vendorProfile: freezed == vendorProfile ? _self.vendorProfile : vendorProfile // ignore: cast_nullable_to_non_nullable
as VendorProfile?,
  ));
}
/// Create a copy of UserProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VendorProfileCopyWith<$Res>? get vendorProfile {
    if (_self.vendorProfile == null) {
    return null;
  }

  return $VendorProfileCopyWith<$Res>(_self.vendorProfile!, (value) {
    return _then(_self.copyWith(vendorProfile: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserProfileResponse].
extension UserProfileResponsePatterns on UserProfileResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProfileResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProfileResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProfileResponse value)  $default,){
final _that = this;
switch (_that) {
case _UserProfileResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProfileResponse value)?  $default,){
final _that = this;
switch (_that) {
case _UserProfileResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String accountType, @JsonKey(name: 'verified')  bool isVerified,  VendorProfile? vendorProfile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProfileResponse() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.accountType,_that.isVerified,_that.vendorProfile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String accountType, @JsonKey(name: 'verified')  bool isVerified,  VendorProfile? vendorProfile)  $default,) {final _that = this;
switch (_that) {
case _UserProfileResponse():
return $default(_that.id,_that.name,_that.email,_that.accountType,_that.isVerified,_that.vendorProfile);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  String accountType, @JsonKey(name: 'verified')  bool isVerified,  VendorProfile? vendorProfile)?  $default,) {final _that = this;
switch (_that) {
case _UserProfileResponse() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.accountType,_that.isVerified,_that.vendorProfile);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProfileResponse implements UserProfileResponse {
  const _UserProfileResponse({required this.id, required this.name, required this.email, required this.accountType, @JsonKey(name: 'verified') required this.isVerified, this.vendorProfile});
  factory _UserProfileResponse.fromJson(Map<String, dynamic> json) => _$UserProfileResponseFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override final  String accountType;
@override@JsonKey(name: 'verified') final  bool isVerified;
@override final  VendorProfile? vendorProfile;

/// Create a copy of UserProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProfileResponseCopyWith<_UserProfileResponse> get copyWith => __$UserProfileResponseCopyWithImpl<_UserProfileResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProfileResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProfileResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.accountType, accountType) || other.accountType == accountType)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.vendorProfile, vendorProfile) || other.vendorProfile == vendorProfile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,accountType,isVerified,vendorProfile);

@override
String toString() {
  return 'UserProfileResponse(id: $id, name: $name, email: $email, accountType: $accountType, isVerified: $isVerified, vendorProfile: $vendorProfile)';
}


}

/// @nodoc
abstract mixin class _$UserProfileResponseCopyWith<$Res> implements $UserProfileResponseCopyWith<$Res> {
  factory _$UserProfileResponseCopyWith(_UserProfileResponse value, $Res Function(_UserProfileResponse) _then) = __$UserProfileResponseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, String accountType,@JsonKey(name: 'verified') bool isVerified, VendorProfile? vendorProfile
});


@override $VendorProfileCopyWith<$Res>? get vendorProfile;

}
/// @nodoc
class __$UserProfileResponseCopyWithImpl<$Res>
    implements _$UserProfileResponseCopyWith<$Res> {
  __$UserProfileResponseCopyWithImpl(this._self, this._then);

  final _UserProfileResponse _self;
  final $Res Function(_UserProfileResponse) _then;

/// Create a copy of UserProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? accountType = null,Object? isVerified = null,Object? vendorProfile = freezed,}) {
  return _then(_UserProfileResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,accountType: null == accountType ? _self.accountType : accountType // ignore: cast_nullable_to_non_nullable
as String,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,vendorProfile: freezed == vendorProfile ? _self.vendorProfile : vendorProfile // ignore: cast_nullable_to_non_nullable
as VendorProfile?,
  ));
}

/// Create a copy of UserProfileResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VendorProfileCopyWith<$Res>? get vendorProfile {
    if (_self.vendorProfile == null) {
    return null;
  }

  return $VendorProfileCopyWith<$Res>(_self.vendorProfile!, (value) {
    return _then(_self.copyWith(vendorProfile: value));
  });
}
}


/// @nodoc
mixin _$VendorProfile {

 String? get id; String? get businessName; String? get businessEmail; String? get phone;
/// Create a copy of VendorProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VendorProfileCopyWith<VendorProfile> get copyWith => _$VendorProfileCopyWithImpl<VendorProfile>(this as VendorProfile, _$identity);

  /// Serializes this VendorProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VendorProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.businessEmail, businessEmail) || other.businessEmail == businessEmail)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,businessName,businessEmail,phone);

@override
String toString() {
  return 'VendorProfile(id: $id, businessName: $businessName, businessEmail: $businessEmail, phone: $phone)';
}


}

/// @nodoc
abstract mixin class $VendorProfileCopyWith<$Res>  {
  factory $VendorProfileCopyWith(VendorProfile value, $Res Function(VendorProfile) _then) = _$VendorProfileCopyWithImpl;
@useResult
$Res call({
 String? id, String? businessName, String? businessEmail, String? phone
});




}
/// @nodoc
class _$VendorProfileCopyWithImpl<$Res>
    implements $VendorProfileCopyWith<$Res> {
  _$VendorProfileCopyWithImpl(this._self, this._then);

  final VendorProfile _self;
  final $Res Function(VendorProfile) _then;

/// Create a copy of VendorProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? businessName = freezed,Object? businessEmail = freezed,Object? phone = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,businessEmail: freezed == businessEmail ? _self.businessEmail : businessEmail // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VendorProfile].
extension VendorProfilePatterns on VendorProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VendorProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VendorProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VendorProfile value)  $default,){
final _that = this;
switch (_that) {
case _VendorProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VendorProfile value)?  $default,){
final _that = this;
switch (_that) {
case _VendorProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id,  String? businessName,  String? businessEmail,  String? phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VendorProfile() when $default != null:
return $default(_that.id,_that.businessName,_that.businessEmail,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id,  String? businessName,  String? businessEmail,  String? phone)  $default,) {final _that = this;
switch (_that) {
case _VendorProfile():
return $default(_that.id,_that.businessName,_that.businessEmail,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id,  String? businessName,  String? businessEmail,  String? phone)?  $default,) {final _that = this;
switch (_that) {
case _VendorProfile() when $default != null:
return $default(_that.id,_that.businessName,_that.businessEmail,_that.phone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VendorProfile implements VendorProfile {
  const _VendorProfile({this.id, this.businessName, this.businessEmail, this.phone});
  factory _VendorProfile.fromJson(Map<String, dynamic> json) => _$VendorProfileFromJson(json);

@override final  String? id;
@override final  String? businessName;
@override final  String? businessEmail;
@override final  String? phone;

/// Create a copy of VendorProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VendorProfileCopyWith<_VendorProfile> get copyWith => __$VendorProfileCopyWithImpl<_VendorProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VendorProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VendorProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.businessName, businessName) || other.businessName == businessName)&&(identical(other.businessEmail, businessEmail) || other.businessEmail == businessEmail)&&(identical(other.phone, phone) || other.phone == phone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,businessName,businessEmail,phone);

@override
String toString() {
  return 'VendorProfile(id: $id, businessName: $businessName, businessEmail: $businessEmail, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$VendorProfileCopyWith<$Res> implements $VendorProfileCopyWith<$Res> {
  factory _$VendorProfileCopyWith(_VendorProfile value, $Res Function(_VendorProfile) _then) = __$VendorProfileCopyWithImpl;
@override @useResult
$Res call({
 String? id, String? businessName, String? businessEmail, String? phone
});




}
/// @nodoc
class __$VendorProfileCopyWithImpl<$Res>
    implements _$VendorProfileCopyWith<$Res> {
  __$VendorProfileCopyWithImpl(this._self, this._then);

  final _VendorProfile _self;
  final $Res Function(_VendorProfile) _then;

/// Create a copy of VendorProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? businessName = freezed,Object? businessEmail = freezed,Object? phone = freezed,}) {
  return _then(_VendorProfile(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,businessName: freezed == businessName ? _self.businessName : businessName // ignore: cast_nullable_to_non_nullable
as String?,businessEmail: freezed == businessEmail ? _self.businessEmail : businessEmail // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
