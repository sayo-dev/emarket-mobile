import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile_response.freezed.dart';
part 'user_profile_response.g.dart';

@freezed
abstract class UserProfileResponse with _$UserProfileResponse {
  const factory UserProfileResponse({
    required String id,
    required String name,
    required String email,
    required String accountType,
    @JsonKey(name: 'verified') required bool isVerified,
    VendorProfile? vendorProfile,
  }) = _UserProfileResponse;

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$UserProfileResponseFromJson(json);
}

@freezed
abstract class VendorProfile with _$VendorProfile {
  const factory VendorProfile({
    String? id,
    String? businessName,
    String? businessEmail,
    String? phone,
  }) = _VendorProfile;

  factory VendorProfile.fromJson(Map<String, dynamic> json) =>
      _$VendorProfileFromJson(json);
}
