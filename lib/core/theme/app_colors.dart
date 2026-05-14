part of 'theme.dart';

class AppColors {
  // Brand Colors
  static const primary = Color(0xffA39184); // Warm Taupe
  static const secondary = Color(0xffF9F7F2); // Off-White/Cream
  static const accent = Color(0xff4A423C); // Espresso

  // UI Colors
  static const white = Colors.white;
  static const black = Colors.black;
  static const transparent = Colors.transparent;
  static const success = Color(0xFF4CAF50); // Vibrant green for success actions

  // Grey scale (fallback)
  static const grey50 = Color(0xffE8E8E8);
  static const textSecondary = Color(0xff9E9E9E); // Grey for secondary text
  static const grey700 = Color(0xff3B3B3B);

  // Dark Mode Colors
  static const darkBackground = Color(0xff1A1614); // Very dark espresso
  static const darkSurface = Color(0xff2C2420); // Dark espresso
  static const darkText = Color(0xffF9F7F2); // Off-White
}

Map<int, Color> kPrimaryMap = {
  50: const Color.fromRGBO(163, 145, 132, .1),
  100: const Color.fromRGBO(163, 145, 132, .2),
  200: const Color.fromRGBO(163, 145, 132, .3),
  300: const Color.fromRGBO(163, 145, 132, .4),
  400: const Color.fromRGBO(163, 145, 132, .5),
  500: const Color.fromRGBO(163, 145, 132, .6),
  600: const Color.fromRGBO(163, 145, 132, .7),
  700: const Color.fromRGBO(163, 145, 132, .8),
  800: const Color.fromRGBO(163, 145, 132, .9),
  900: const Color.fromRGBO(163, 145, 132, 1),
};

MaterialColor kMaterialColor = MaterialColor(
  AppColors.primary.value,
  kPrimaryMap,
);
