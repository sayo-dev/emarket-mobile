import 'package:injectable/injectable.dart';
import '../../../core/network/api_client.dart';
import '../../../core/resources/configs/api_endpoints.dart';
import 'models/login_request.dart';
import 'models/login_response.dart';
import 'models/register_account_request.dart';
import 'models/vendor_request.dart';

@lazySingleton
class AuthDataSource {
  final ApiClient _client;

  AuthDataSource(this._client);

  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _client.post(
      ApiEndpoints.login,
      data: request.toJson(),
    );
    return LoginResponse.fromJson(response.data);
  }

  Future<void> registerCustomer(RegisterAccountRequest request) async {
    await _client.post(
      ApiEndpoints.registerCustomer,
      data: request.toJson(),
    );
  }

  Future<void> registerVendor(VendorRequest request) async {
    await _client.post(
      ApiEndpoints.registerVendor,
      data: request.toJson(),
    );
  }

  Future<void> verifyOtp(String email, String otp) async {
    await _client.post(
      ApiEndpoints.verifyOtp,
      data: {'email': email, 'otp': otp},
    );
  }

  Future<void> resendOtp(String email) async {
    await _client.post(
      ApiEndpoints.resendOtp,
      data: {'email': email},
    );
  }

}
