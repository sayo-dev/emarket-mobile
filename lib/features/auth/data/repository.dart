import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/network/exceptions/api_exceptions.dart';
import '../../../shared/services/app_globals.dart';
import 'datasource.dart';
import 'models/login_request.dart';
import 'models/login_response.dart';
import 'models/register_account_request.dart';
import 'models/vendor_request.dart';

@lazySingleton
class AuthRepository {
  final AuthDataSource _dataSource;
  final AppGlobals _globals;

  AuthRepository(this._dataSource, this._globals);

  Future<Either<String, LoginResponse>> login(LoginRequest request) async {
    try {
      final response = await _dataSource.login(request);
      
      await _globals.setToken(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );
      await _globals.setAccountType(response.accountType);
      
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> registerCustomer(RegisterAccountRequest request) async {
    try {
      await _dataSource.registerCustomer(request);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> registerVendor(VendorRequest request) async {
    try {
      await _dataSource.registerVendor(request);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> verifyOtp(String email, String otp) async {
    try {
      await _dataSource.verifyOtp(email, otp);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> resendOtp(String email) async {
    try {
      await _dataSource.resendOtp(email);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }
}

