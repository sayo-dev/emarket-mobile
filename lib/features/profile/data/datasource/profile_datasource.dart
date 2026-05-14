import 'package:injectable/injectable.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/resources/configs/api_endpoints.dart';
import '../models/user_profile_response.dart';

@lazySingleton
class ProfileDataSource {
  final ApiClient _apiClient;

  ProfileDataSource(this._apiClient);

  Future<UserProfileResponse> getProfile() async {
    final response = await _apiClient.get(ApiEndpoints.userProfile);
    return UserProfileResponse.fromJson(response.data['data']);
  }
}
