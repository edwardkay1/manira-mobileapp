import 'package:get/get.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/shop/shop_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/seller/seller_dashboard_screen.dart';
import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/product_provider.dart';
import '../providers/seller_provider.dart';

class RouteGenerator {
  /// Initialize providers
  static void setupProviders() {
    Get.lazyPut<AuthProvider>(() => AuthProvider());
    Get.lazyPut<CartProvider>(() => CartProvider());
    Get.lazyPut<ProductProvider>(() => ProductProvider());
    Get.lazyPut<SellerProvider>(() => SellerProvider());
  }

  /// App routes
  static final routes = [
    // Splash & Auth
    GetPage(
      name: '/',
      page: () => const SplashScreen(),
      transition: Transition.fade,
    ),
    GetPage(
      name: '/login',
      page: () => const LoginScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: '/signup',
      page: () => const SignupScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: '/forgot-password',
      page: () => const ForgotPasswordScreen(),
      transition: Transition.rightToLeft,
    ),

    // Main Navigation
    GetPage(
      name: '/home',
      page: () => const HomeScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: '/shop',
      page: () => const ShopScreen(),
      transition: Transition.fadeIn,
    ),

    // Seller Routes
    GetPage(
      name: '/seller/dashboard',
      page: () => const SellerDashboardScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: '/seller/setup',
      page: () => const SellerDashboardScreen(), // Placeholder
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: '/seller/add-product',
      page: () => const SellerDashboardScreen(), // Placeholder
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: '/seller/subscription',
      page: () => const SellerDashboardScreen(), // Placeholder
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: '/seller/edit-profile',
      page: () => const SellerDashboardScreen(), // Placeholder
      transition: Transition.rightToLeft,
    ),

    // Other Routes (Placeholders)
    GetPage(
      name: '/cart',
      page: () => const HomeScreen(), // Placeholder
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: '/product/:id',
      page: () => const HomeScreen(), // Placeholder
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: '/terms',
      page: () => const HomeScreen(), // Placeholder
      transition: Transition.fadeIn,
    ),
  ];
}
