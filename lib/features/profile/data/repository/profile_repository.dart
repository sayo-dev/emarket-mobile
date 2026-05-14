import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/exceptions/api_exceptions.dart';
import '../datasource/profile_datasource.dart';
import '../models/user_profile_response.dart';

@lazySingleton
class ProfileRepository {
  final ProfileDataSource _dataSource;

  ProfileRepository(this._dataSource);

  Future<Either<String, UserProfileResponse>> getProfile() async {
    try {
      final profile = await _dataSource.getProfile();
      return Right(profile);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }
}
