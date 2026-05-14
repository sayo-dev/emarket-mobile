// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductResponse {

 int get id; String get name; String get description; double get basePrice; String get productStatus; String get vendorId; String get categoryName; List<VariantResponse> get variants;@JsonKey(name: 'image_url') String? get imageUrl; double? get averageRating;
/// Create a copy of ProductResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductResponseCopyWith<ProductResponse> get copyWith => _$ProductResponseCopyWithImpl<ProductResponse>(this as ProductResponse, _$identity);

  /// Serializes this ProductResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.productStatus, productStatus) || other.productStatus == productStatus)&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&const DeepCollectionEquality().equals(other.variants, variants)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,basePrice,productStatus,vendorId,categoryName,const DeepCollectionEquality().hash(variants),imageUrl,averageRating);

@override
String toString() {
  return 'ProductResponse(id: $id, name: $name, description: $description, basePrice: $basePrice, productStatus: $productStatus, vendorId: $vendorId, categoryName: $categoryName, variants: $variants, imageUrl: $imageUrl, averageRating: $averageRating)';
}


}

/// @nodoc
abstract mixin class $ProductResponseCopyWith<$Res>  {
  factory $ProductResponseCopyWith(ProductResponse value, $Res Function(ProductResponse) _then) = _$ProductResponseCopyWithImpl;
@useResult
$Res call({
 int id, String name, String description, double basePrice, String productStatus, String vendorId, String categoryName, List<VariantResponse> variants,@JsonKey(name: 'image_url') String? imageUrl, double? averageRating
});




}
/// @nodoc
class _$ProductResponseCopyWithImpl<$Res>
    implements $ProductResponseCopyWith<$Res> {
  _$ProductResponseCopyWithImpl(this._self, this._then);

  final ProductResponse _self;
  final $Res Function(ProductResponse) _then;

/// Create a copy of ProductResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? basePrice = null,Object? productStatus = null,Object? vendorId = null,Object? categoryName = null,Object? variants = null,Object? imageUrl = freezed,Object? averageRating = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,productStatus: null == productStatus ? _self.productStatus : productStatus // ignore: cast_nullable_to_non_nullable
as String,vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,variants: null == variants ? _self.variants : variants // ignore: cast_nullable_to_non_nullable
as List<VariantResponse>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,averageRating: freezed == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductResponse].
extension ProductResponsePatterns on ProductResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductResponse value)  $default,){
final _that = this;
switch (_that) {
case _ProductResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ProductResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String description,  double basePrice,  String productStatus,  String vendorId,  String categoryName,  List<VariantResponse> variants, @JsonKey(name: 'image_url')  String? imageUrl,  double? averageRating)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductResponse() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.basePrice,_that.productStatus,_that.vendorId,_that.categoryName,_that.variants,_that.imageUrl,_that.averageRating);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String description,  double basePrice,  String productStatus,  String vendorId,  String categoryName,  List<VariantResponse> variants, @JsonKey(name: 'image_url')  String? imageUrl,  double? averageRating)  $default,) {final _that = this;
switch (_that) {
case _ProductResponse():
return $default(_that.id,_that.name,_that.description,_that.basePrice,_that.productStatus,_that.vendorId,_that.categoryName,_that.variants,_that.imageUrl,_that.averageRating);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String description,  double basePrice,  String productStatus,  String vendorId,  String categoryName,  List<VariantResponse> variants, @JsonKey(name: 'image_url')  String? imageUrl,  double? averageRating)?  $default,) {final _that = this;
switch (_that) {
case _ProductResponse() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.basePrice,_that.productStatus,_that.vendorId,_that.categoryName,_that.variants,_that.imageUrl,_that.averageRating);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductResponse implements ProductResponse {
  const _ProductResponse({required this.id, required this.name, required this.description, required this.basePrice, required this.productStatus, required this.vendorId, required this.categoryName, required final  List<VariantResponse> variants, @JsonKey(name: 'image_url') this.imageUrl, this.averageRating}): _variants = variants;
  factory _ProductResponse.fromJson(Map<String, dynamic> json) => _$ProductResponseFromJson(json);

@override final  int id;
@override final  String name;
@override final  String description;
@override final  double basePrice;
@override final  String productStatus;
@override final  String vendorId;
@override final  String categoryName;
 final  List<VariantResponse> _variants;
@override List<VariantResponse> get variants {
  if (_variants is EqualUnmodifiableListView) return _variants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_variants);
}

@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override final  double? averageRating;

/// Create a copy of ProductResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductResponseCopyWith<_ProductResponse> get copyWith => __$ProductResponseCopyWithImpl<_ProductResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&(identical(other.productStatus, productStatus) || other.productStatus == productStatus)&&(identical(other.vendorId, vendorId) || other.vendorId == vendorId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&const DeepCollectionEquality().equals(other._variants, _variants)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,basePrice,productStatus,vendorId,categoryName,const DeepCollectionEquality().hash(_variants),imageUrl,averageRating);

@override
String toString() {
  return 'ProductResponse(id: $id, name: $name, description: $description, basePrice: $basePrice, productStatus: $productStatus, vendorId: $vendorId, categoryName: $categoryName, variants: $variants, imageUrl: $imageUrl, averageRating: $averageRating)';
}


}

/// @nodoc
abstract mixin class _$ProductResponseCopyWith<$Res> implements $ProductResponseCopyWith<$Res> {
  factory _$ProductResponseCopyWith(_ProductResponse value, $Res Function(_ProductResponse) _then) = __$ProductResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String description, double basePrice, String productStatus, String vendorId, String categoryName, List<VariantResponse> variants,@JsonKey(name: 'image_url') String? imageUrl, double? averageRating
});




}
/// @nodoc
class __$ProductResponseCopyWithImpl<$Res>
    implements _$ProductResponseCopyWith<$Res> {
  __$ProductResponseCopyWithImpl(this._self, this._then);

  final _ProductResponse _self;
  final $Res Function(_ProductResponse) _then;

/// Create a copy of ProductResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? basePrice = null,Object? productStatus = null,Object? vendorId = null,Object? categoryName = null,Object? variants = null,Object? imageUrl = freezed,Object? averageRating = freezed,}) {
  return _then(_ProductResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,productStatus: null == productStatus ? _self.productStatus : productStatus // ignore: cast_nullable_to_non_nullable
as String,vendorId: null == vendorId ? _self.vendorId : vendorId // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,variants: null == variants ? _self._variants : variants // ignore: cast_nullable_to_non_nullable
as List<VariantResponse>,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,averageRating: freezed == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$VariantResponse {

 int get id; String get sku; String get name; double get priceModifier; int get stockQuantity; int? get reservedQuantity;
/// Create a copy of VariantResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VariantResponseCopyWith<VariantResponse> get copyWith => _$VariantResponseCopyWithImpl<VariantResponse>(this as VariantResponse, _$identity);

  /// Serializes this VariantResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VariantResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceModifier, priceModifier) || other.priceModifier == priceModifier)&&(identical(other.stockQuantity, stockQuantity) || other.stockQuantity == stockQuantity)&&(identical(other.reservedQuantity, reservedQuantity) || other.reservedQuantity == reservedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sku,name,priceModifier,stockQuantity,reservedQuantity);

@override
String toString() {
  return 'VariantResponse(id: $id, sku: $sku, name: $name, priceModifier: $priceModifier, stockQuantity: $stockQuantity, reservedQuantity: $reservedQuantity)';
}


}

/// @nodoc
abstract mixin class $VariantResponseCopyWith<$Res>  {
  factory $VariantResponseCopyWith(VariantResponse value, $Res Function(VariantResponse) _then) = _$VariantResponseCopyWithImpl;
@useResult
$Res call({
 int id, String sku, String name, double priceModifier, int stockQuantity, int? reservedQuantity
});




}
/// @nodoc
class _$VariantResponseCopyWithImpl<$Res>
    implements $VariantResponseCopyWith<$Res> {
  _$VariantResponseCopyWithImpl(this._self, this._then);

  final VariantResponse _self;
  final $Res Function(VariantResponse) _then;

/// Create a copy of VariantResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sku = null,Object? name = null,Object? priceModifier = null,Object? stockQuantity = null,Object? reservedQuantity = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sku: null == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceModifier: null == priceModifier ? _self.priceModifier : priceModifier // ignore: cast_nullable_to_non_nullable
as double,stockQuantity: null == stockQuantity ? _self.stockQuantity : stockQuantity // ignore: cast_nullable_to_non_nullable
as int,reservedQuantity: freezed == reservedQuantity ? _self.reservedQuantity : reservedQuantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [VariantResponse].
extension VariantResponsePatterns on VariantResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VariantResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VariantResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VariantResponse value)  $default,){
final _that = this;
switch (_that) {
case _VariantResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VariantResponse value)?  $default,){
final _that = this;
switch (_that) {
case _VariantResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String sku,  String name,  double priceModifier,  int stockQuantity,  int? reservedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VariantResponse() when $default != null:
return $default(_that.id,_that.sku,_that.name,_that.priceModifier,_that.stockQuantity,_that.reservedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String sku,  String name,  double priceModifier,  int stockQuantity,  int? reservedQuantity)  $default,) {final _that = this;
switch (_that) {
case _VariantResponse():
return $default(_that.id,_that.sku,_that.name,_that.priceModifier,_that.stockQuantity,_that.reservedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String sku,  String name,  double priceModifier,  int stockQuantity,  int? reservedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _VariantResponse() when $default != null:
return $default(_that.id,_that.sku,_that.name,_that.priceModifier,_that.stockQuantity,_that.reservedQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VariantResponse implements VariantResponse {
  const _VariantResponse({required this.id, required this.sku, required this.name, required this.priceModifier, required this.stockQuantity, this.reservedQuantity});
  factory _VariantResponse.fromJson(Map<String, dynamic> json) => _$VariantResponseFromJson(json);

@override final  int id;
@override final  String sku;
@override final  String name;
@override final  double priceModifier;
@override final  int stockQuantity;
@override final  int? reservedQuantity;

/// Create a copy of VariantResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VariantResponseCopyWith<_VariantResponse> get copyWith => __$VariantResponseCopyWithImpl<_VariantResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VariantResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VariantResponse&&(identical(other.id, id) || other.id == id)&&(identical(other.sku, sku) || other.sku == sku)&&(identical(other.name, name) || other.name == name)&&(identical(other.priceModifier, priceModifier) || other.priceModifier == priceModifier)&&(identical(other.stockQuantity, stockQuantity) || other.stockQuantity == stockQuantity)&&(identical(other.reservedQuantity, reservedQuantity) || other.reservedQuantity == reservedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sku,name,priceModifier,stockQuantity,reservedQuantity);

@override
String toString() {
  return 'VariantResponse(id: $id, sku: $sku, name: $name, priceModifier: $priceModifier, stockQuantity: $stockQuantity, reservedQuantity: $reservedQuantity)';
}


}

/// @nodoc
abstract mixin class _$VariantResponseCopyWith<$Res> implements $VariantResponseCopyWith<$Res> {
  factory _$VariantResponseCopyWith(_VariantResponse value, $Res Function(_VariantResponse) _then) = __$VariantResponseCopyWithImpl;
@override @useResult
$Res call({
 int id, String sku, String name, double priceModifier, int stockQuantity, int? reservedQuantity
});




}
/// @nodoc
class __$VariantResponseCopyWithImpl<$Res>
    implements _$VariantResponseCopyWith<$Res> {
  __$VariantResponseCopyWithImpl(this._self, this._then);

  final _VariantResponse _self;
  final $Res Function(_VariantResponse) _then;

/// Create a copy of VariantResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sku = null,Object? name = null,Object? priceModifier = null,Object? stockQuantity = null,Object? reservedQuantity = freezed,}) {
  return _then(_VariantResponse(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sku: null == sku ? _self.sku : sku // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,priceModifier: null == priceModifier ? _self.priceModifier : priceModifier // ignore: cast_nullable_to_non_nullable
as double,stockQuantity: null == stockQuantity ? _self.stockQuantity : stockQuantity // ignore: cast_nullable_to_non_nullable
as int,reservedQuantity: freezed == reservedQuantity ? _self.reservedQuantity : reservedQuantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
