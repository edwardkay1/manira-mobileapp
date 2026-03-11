class AppConstants {
  // App Info
  static const String appName = 'Manira Store';
  static const String appVersion = '1.0.0';
  
  // API & Services
  static const String firebaseProjectId = 'YOUR_PROJECT_ID';
  static const String cloudinaryCloudName = 'YOUR_CLOUD_NAME';
  static const String cloudinaryApiKey = 'YOUR_API_KEY';
  
  // Firestore Collections
  static const String usersCollection = 'users';
  static const String sellersCollection = 'sellers';
  static const String productsCollection = 'products';
  static const String ordersCollection = 'orders';
  static const String subscriptionsCollection = 'subscriptions';
  static const String categoriesCollection = 'categories';
  
  // WhatsApp
  static const String whatsappBaseUrl = 'https://wa.me/';
  
  // Default Values
  static const int defaultPageSize = 20;
  static const int imageLoadTimeoutSeconds = 30;
  static const int apiTimeoutSeconds = 30;
  
  // Subscription Tiers
  static const Map<String, double> subscriptionPrices = {
    'free': 0.0,
    'rent': 50000.0,
    'premium': 100000.0,
    'enterprise': 250000.0,
  };
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxProductNameLength = 100;
  static const int maxProductDescriptionLength = 1000;
  
  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 24);
  static const Duration sessionDuration = Duration(hours: 1);
  
  // Phone number
  static const String ugandaCountryCode = '+256';
  static const String ugandaDialCode = '256';
  
  // Selectors for UI elements
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1200;
}

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String shop = '/shop';
  static const String shopDetail = '/shop/:sellerId';
  static const String product = '/product/:productId';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String resetPassword = '/reset-password';
  static const String profile = '/profile';
  static const String sellerDashboard = '/seller/dashboard';
  static const String sellerProducts = '/seller/products';
  static const String sellerAddProduct = '/seller/add-product';
  static const String sellerEditProduct = '/seller/edit-product/:productId';
  static const String sellerSettings = '/seller/settings';
  static const String sellerSubscription = '/seller/subscription';
  static const String adminDashboard = '/admin/dashboard';
  static const String adminSellers = '/admin/sellers';
  static const String adminProducts = '/admin/products';
  static const String adminSubscriptions = '/admin/subscriptions';
  static const String guide = '/guide';
  static const String security = '/security';
  static const String terms = '/terms';
  static const String about = '/about';
  static const String settings = '/settings';
}

class ErrorMessages {
  static const String networkError = 'Network error. Please check your connection.';
  static const String timeoutError = 'Request timed out. Please try again.';
  static const String unauthorizedError = 'Unauthorized. Please log in again.';
  static const String notFoundError = 'Resource not found.';
  static const String serverError = 'Server error. Please try again later.';
  static const String unknownError = 'An unknown error occurred.';
  static const String invalidEmail = 'Please enter a valid email address.';
  static const String invalidPassword = 'Password must be at least 8 characters.';
  static const String passwordMismatch = 'Passwords do not match.';
  static const String userNotFound = 'User not found.';
  static const String emailAlreadyExists = 'Email already registered.';
}

class SuccessMessages {
  static const String loginSuccess = 'Logged in successfully!';
  static const String signupSuccess = 'Account created successfully!';
  static const String logoutSuccess = 'Logged out successfully!';
  static const String productAddedToCart = 'Product added to cart!';
  static const String productRemovedFromCart = 'Product removed from cart!';
  static const String updateSuccess = 'Updated successfully!';
  static const String saveSuccess = 'Saved successfully!';
  static const String deleteSuccess = 'Deleted successfully!';
  static const String uploadSuccess = 'Uploaded successfully!';
}
