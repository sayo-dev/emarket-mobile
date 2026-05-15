import 'package:emarket/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:emarket/features/vendor/presentation/bloc/vendor_settings_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/theme/theme.dart';
import 'core/di/injection.dart';
import 'shared/services/navigation_service.dart';
import 'shared/services/app_globals.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/product/presentation/bloc/product_bloc.dart';
import 'features/vendor/presentation/bloc/vendor_order_bloc.dart';
import 'features/cart/presentation/bloc/cart_bloc.dart';
import 'features/order/presentation/bloc/order_bloc.dart';
import 'features/profile/presentation/bloc/profile_bloc.dart';
import 'features/product/presentation/bloc/category_bloc.dart';
import 'features/vendor/presentation/bloc/add_product_bloc.dart';
import 'features/admin/presentation/bloc/admin_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => sl<AuthBloc>()),
          BlocProvider(
            create: (context) =>
                sl<ProductBloc>()..add(const ProductListRequested()),
          ),
          BlocProvider(create: (context) => sl<VendorOrderBloc>()),
          BlocProvider(create: (context) => sl<CartBloc>()),
          BlocProvider(create: (context) => sl<OrderBloc>()),
          BlocProvider(create: (context) => sl<ProfileBloc>()),
          BlocProvider(create: (context) => sl<CategoryBloc>()),
          BlocProvider(create: (context) => sl<AddProductBloc>()),
          BlocProvider(create: (context) => sl<VendorSettingsBloc>()),
          BlocProvider(create: (context) => sl<AdminBloc>()),
        ],
        child: ValueListenableBuilder<ThemeMode>(
          valueListenable: sl<AppGlobals>().themeMode,
          builder: (context, mode, child) {
            return MaterialApp(
              title: 'E-Market',
              debugShowCheckedModeBanner: false,
              theme: AppThemeData.appThemeData(context),
              darkTheme: AppThemeData.darkThemeData(context),
              themeMode: mode,
              navigatorKey: sl<NavigationService>().navigatorKey,
              onGenerateRoute: AppRoute.onGenerateRoute,
              initialRoute: AppRoute.splash,
            );
          },
        ),
      ),
    );
  }
}
