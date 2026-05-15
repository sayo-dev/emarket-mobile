// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminCategoryResponse _$AdminCategoryResponseFromJson(
  Map<String, dynamic> json,
) => _AdminCategoryResponse(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  parentCategoryId: (json['parentCategoryId'] as num?)?.toInt(),
  children: (json['children'] as List<dynamic>?)
      ?.map((e) => AdminCategoryResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AdminCategoryResponseToJson(
  _AdminCategoryResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'parentCategoryId': instance.parentCategoryId,
  'children': instance.children,
};

_CreateCategoryRequest _$CreateCategoryRequestFromJson(
  Map<String, dynamic> json,
) => _CreateCategoryRequest(
  name: json['name'] as String,
  parentCategoryId: (json['parentCategoryId'] as num?)?.toInt(),
);

Map<String, dynamic> _$CreateCategoryRequestToJson(
  _CreateCategoryRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'parentCategoryId': instance.parentCategoryId,
};
