// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfileResponse _$UserProfileResponseFromJson(Map<String, dynamic> json) =>
    _UserProfileResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      accountType: json['accountType'] as String,
      isVerified: json['verified'] as bool,
      vendorProfile: json['vendorProfile'] == null
          ? null
          : VendorProfile.fromJson(
              json['vendorProfile'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$UserProfileResponseToJson(
  _UserProfileResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'accountType': instance.accountType,
  'verified': instance.isVerified,
  'vendorProfile': instance.vendorProfile,
};

_VendorProfile _$VendorProfileFromJson(Map<String, dynamic> json) =>
    _VendorProfile(
      id: json['id'] as String?,
      businessName: json['businessName'] as String?,
      businessEmail: json['businessEmail'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$VendorProfileToJson(_VendorProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'businessName': instance.businessName,
      'businessEmail': instance.businessEmail,
      'phone': instance.phone,
    };
