import 'package:flutter/material.dart';
import '../../../features/onboarding/presentation/pages/splash_page.dart';
import '../../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../../features/auth/presentation/pages/login_page.dart';
import '../../../features/product/presentation/pages/product_list_page.dart';
import '../../../features/product/presentation/pages/product_detail_page.dart';
import '../../../features/cart/presentation/pages/cart_page.dart';
import '../../../features/order/presentation/pages/order_list_page.dart';
import '../../../features/profile/presentation/pages/profile_page.dart';

class AppRoute {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String productList = '/product-list';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String orders = '/orders';
  static const String profile = '/profile';

  static final Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashPage(),
    onboarding: (context) => const OnboardingPage(),
    login: (context) => const LoginPage(),
    productList: (context) => const ProductListPage(),
    productDetail: (context) => const ProductDetailPage(),
    cart: (context) => const CartPage(),
    orders: (context) => const OrderListPage(),
    profile: (context) => const ProfilePage(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final WidgetBuilder? builder = routes[settings.name];
    if (builder == null) return null;

    if (settings.name == onboarding) {
      return FadeRoute(builder: builder);
    }

    return MaterialPageRoute(builder: builder, settings: settings);
  }
}

class FadeRoute extends PageRouteBuilder {
  final WidgetBuilder builder;

  FadeRoute({required this.builder})
    : super(
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) => builder(context),
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) => FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 800),
      );
}

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<dynamic>? pushNamed(String routeName, {Object? arguments}) {
    return navigatorKey.currentState?.pushNamed(
      routeName,
      arguments: arguments,
    );
  }

  Future<dynamic>? pushReplacementNamed(String routeName, {Object? arguments}) {
    return navigatorKey.currentState?.pushReplacementNamed(
      routeName,
      arguments: arguments,
    );
  }

  Future<dynamic>? pushNamedAndRemoveUntil(String routeName) {
    return navigatorKey.currentState?.pushNamedAndRemoveUntil(
      routeName,
      (route) => false,
    );
  }

  void goBack<T>({T? result}) {
    return navigatorKey.currentState?.pop(result);
  }
}
