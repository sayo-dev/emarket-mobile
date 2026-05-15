// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:local_auth/local_auth.dart' as _i152;
import 'package:screenshot/screenshot.dart' as _i592;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/admin/data/datasource.dart' as _i568;
import '../../features/admin/data/repository.dart' as _i549;
import '../../features/admin/presentation/bloc/admin_bloc.dart' as _i55;
import '../../features/auth/data/datasource.dart' as _i135;
import '../../features/auth/data/repository.dart' as _i121;
import '../../features/auth/presentation/bloc/auth_bloc.dart' as _i797;
import '../../features/cart/data/datasource.dart' as _i797;
import '../../features/cart/data/repository.dart' as _i596;
import '../../features/cart/presentation/bloc/cart_bloc.dart' as _i517;
import '../../features/order/data/datasource.dart' as _i204;
import '../../features/order/data/repository.dart' as _i896;
import '../../features/order/presentation/bloc/order_bloc.dart' as _i404;
import '../../features/product/data/datasource.dart' as _i237;
import '../../features/product/data/repository.dart' as _i1052;
import '../../features/product/presentation/bloc/category_bloc.dart' as _i535;
import '../../features/product/presentation/bloc/product_bloc.dart' as _i415;
import '../../features/profile/data/datasource/profile_datasource.dart'
    as _i320;
import '../../features/profile/data/repository/profile_repository.dart'
    as _i508;
import '../../features/profile/presentation/bloc/profile_bloc.dart' as _i469;
import '../../features/vendor/data/datasource.dart' as _i500;
import '../../features/vendor/data/repository.dart' as _i70;
import '../../features/vendor/presentation/bloc/add_product_bloc.dart' as _i438;
import '../../features/vendor/presentation/bloc/vendor_order_bloc.dart'
    as _i507;
import '../../features/vendor/presentation/bloc/vendor_settings_bloc.dart'
    as _i206;
import '../../shared/services/app_globals.dart' as _i720;
import '../../shared/services/loading_service.dart' as _i1007;
import '../../shared/services/navigation_service.dart' as _i1060;
import '../db/local_storage.dart' as _i139;
import '../network/api_client.dart' as _i557;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i592.ScreenshotController>(
      () => registerModule.screenshotController,
    );
    gh.lazySingleton<_i152.LocalAuthentication>(() => registerModule.localAuth);
    gh.lazySingleton<_i1060.NavigationService>(
      () => _i1060.NavigationService(),
    );
    gh.lazySingleton<_i139.LocalStorage>(
      () => _i139.LocalStorage(
        gh<_i460.SharedPreferences>(),
        gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.lazySingleton<_i1007.LoadingService>(
      () => _i1007.LoadingService(gh<_i1060.NavigationService>()),
    );
    gh.lazySingleton<_i720.AppGlobals>(
      () => _i720.AppGlobals(gh<_i139.LocalStorage>()),
    );
    gh.lazySingleton<_i557.ApiClient>(
      () => _i557.ApiClient(
        gh<_i361.Dio>(),
        gh<_i1060.NavigationService>(),
        gh<_i720.AppGlobals>(),
      ),
    );
    gh.lazySingleton<_i568.AdminDataSource>(
      () => _i568.AdminDataSource(gh<_i557.ApiClient>()),
    );
    gh.lazySingleton<_i135.AuthDataSource>(
      () => _i135.AuthDataSource(gh<_i557.ApiClient>()),
    );
    gh.lazySingleton<_i237.ProductDataSource>(
      () => _i237.ProductDataSource(gh<_i557.ApiClient>()),
    );
    gh.lazySingleton<_i797.CartDataSource>(
      () => _i797.CartDataSource(gh<_i557.ApiClient>()),
    );
    gh.lazySingleton<_i204.OrderDataSource>(
      () => _i204.OrderDataSource(gh<_i557.ApiClient>()),
    );
    gh.lazySingleton<_i320.ProfileDataSource>(
      () => _i320.ProfileDataSource(gh<_i557.ApiClient>()),
    );
    gh.lazySingleton<_i500.VendorDataSource>(
      () => _i500.VendorDataSource(gh<_i557.ApiClient>()),
    );
    gh.lazySingleton<_i896.OrderRepository>(
      () => _i896.OrderRepository(gh<_i204.OrderDataSource>()),
    );
    gh.lazySingleton<_i70.VendorRepository>(
      () => _i70.VendorRepository(gh<_i500.VendorDataSource>()),
    );
    gh.lazySingleton<_i508.ProfileRepository>(
      () => _i508.ProfileRepository(gh<_i320.ProfileDataSource>()),
    );
    gh.factory<_i469.ProfileBloc>(
      () => _i469.ProfileBloc(
        gh<_i508.ProfileRepository>(),
        gh<_i720.AppGlobals>(),
      ),
    );
    gh.factory<_i438.AddProductBloc>(
      () => _i438.AddProductBloc(gh<_i70.VendorRepository>()),
    );
    gh.factory<_i507.VendorOrderBloc>(
      () => _i507.VendorOrderBloc(gh<_i70.VendorRepository>()),
    );
    gh.factory<_i206.VendorSettingsBloc>(
      () => _i206.VendorSettingsBloc(gh<_i70.VendorRepository>()),
    );
    gh.lazySingleton<_i549.AdminRepository>(
      () => _i549.AdminRepository(gh<_i568.AdminDataSource>()),
    );
    gh.lazySingleton<_i596.CartRepository>(
      () => _i596.CartRepository(gh<_i797.CartDataSource>()),
    );
    gh.lazySingleton<_i121.AuthRepository>(
      () => _i121.AuthRepository(
        gh<_i135.AuthDataSource>(),
        gh<_i720.AppGlobals>(),
      ),
    );
    gh.lazySingleton<_i1052.ProductRepository>(
      () => _i1052.ProductRepository(gh<_i237.ProductDataSource>()),
    );
    gh.factory<_i404.OrderBloc>(
      () => _i404.OrderBloc(gh<_i896.OrderRepository>()),
    );
    gh.factory<_i797.AuthBloc>(
      () => _i797.AuthBloc(gh<_i121.AuthRepository>()),
    );
    gh.factory<_i55.AdminBloc>(
      () => _i55.AdminBloc(gh<_i549.AdminRepository>()),
    );
    gh.factory<_i517.CartBloc>(
      () => _i517.CartBloc(gh<_i596.CartRepository>()),
    );
    gh.factory<_i535.CategoryBloc>(
      () => _i535.CategoryBloc(gh<_i1052.ProductRepository>()),
    );
    gh.factory<_i415.ProductBloc>(
      () => _i415.ProductBloc(gh<_i1052.ProductRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
