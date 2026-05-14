part of 'theme.dart';

class AppThemeData {
  static ThemeData appThemeData(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      primarySwatch: kMaterialColor,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor:
          AppColors.secondary, // Off-White/Cream for backgrounds
      drawerTheme: const DrawerThemeData(backgroundColor: AppColors.secondary),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.primary,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.white,
      ),
      brightness: Brightness.light,
    );
  }

  static ThemeData darkThemeData(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      primarySwatch: kMaterialColor,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.darkBackground,
      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.darkBackground,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.primary,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.darkSurface,
      ),
      brightness: Brightness.dark,
    );
  }
}
