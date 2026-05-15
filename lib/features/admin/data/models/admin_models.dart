import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_models.freezed.dart';
part 'admin_models.g.dart';

@freezed
abstract class AdminCategoryResponse with _$AdminCategoryResponse {
  const factory AdminCategoryResponse({
    required int id,
    required String name,
    int? parentCategoryId,
    List<AdminCategoryResponse>? children,
  }) = _AdminCategoryResponse;

  factory AdminCategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$AdminCategoryResponseFromJson(json);
}

@freezed
abstract class CreateCategoryRequest with _$CreateCategoryRequest {
  const factory CreateCategoryRequest({
    required String name,
    int? parentCategoryId,
  }) = _CreateCategoryRequest;

  factory CreateCategoryRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateCategoryRequestFromJson(json);
}
