import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/theme/theme.dart';
import 'core/di/injection.dart';
import 'shared/services/navigation_service.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: sl<ValueNotifier<ThemeMode>>(),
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
    );
  }
}
