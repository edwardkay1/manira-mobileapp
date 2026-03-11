# Manira Store - Quick Start Guide

## What's Been Built

You now have a fully-scaffolded Flutter mobile app with:
- ✅ Complete design system (Material 3 with custom branding)
- ✅ 8 major screens (Home, Shop, Auth, Seller Dashboard)
- ✅ State management (GetX providers for Auth, Cart, Products, Seller)
- ✅ Backend services (Firebase, Cloudinary, WhatsApp integration)
- ✅ Navigation system (14 routes configured)
- ✅ 5 reusable custom widgets
- ✅ Utility functions (validators, formatters, helpers, extensions)

## Getting Started (5 Minutes)

### 1. Install Dependencies
```bash
cd /Users/edward/flutter_application_1
flutter pub get
```

### 2. Set Up Firebase (10 minutes)
Follow the detailed guide in `FIREBASE_SETUP.md`:
1. Create Firebase project
2. Download google-services.json for Android
3. Download GoogleService-Info.plist for iOS
4. Update .env.local with your API keys

### 3. Run on Simulator/Emulator
```bash
# iOS Simulator
flutter run -d iPhone

# Android Emulator
flutter run -d emulator

# Web (for quick testing)
flutter run -d chrome
```

## Project Structure Overview

```
lib/
├── main.dart                    # App entry point
├── config/
│   ├── theme.dart              # Material 3 design system
│   ├── constants.dart           # App constants & routes
│   └── routes.dart              # Navigation configuration
├── models/                      # Freezed data models
│   ├── user.dart
│   ├── product.dart
│   ├── cart_item.dart
│   ├── seller.dart
│   └── order.dart
├── services/                    # Backend integration
│   ├── firebase_service.dart
│   ├── cloudinary_service.dart
│   └── whatsapp_service.dart
├── providers/                   # GetX state management
│   ├── auth_provider.dart
│   ├── cart_provider.dart
│   ├── product_provider.dart
│   └── seller_provider.dart
├── screens/
│   ├── splash/
│   │   └── splash_screen.dart
│   ├── home/
│   │   ├── home_screen.dart
│   │   └── widgets/
│   │       ├── hero_section.dart
│   │       ├── features_section.dart
│   │       ├── testimonials_section.dart
│   │       ├── pricing_section.dart
│   │       └── faq_section.dart
│   ├── shop/
│   │   └── shop_screen.dart
│   ├── auth/
│   │   ├── login_screen.dart
│   │   ├── signup_screen.dart
│   │   └── forgot_password_screen.dart
│   └── seller/
│       └── seller_dashboard_screen.dart
├── widgets/
│   └── custom_widgets.dart      # Reusable components
└── utils/
    ├── validators.dart
    ├── formatters.dart
    ├── helpers.dart
    └── extensions.dart
```

## Key Features by Screen

### 🏠 Home Screen
- Hero section with CTAs
- 4-feature grid
- Testimonial carousel
- 3-tier pricing comparison
- Expandable FAQ
- Responsive footer

### 🛒 Shop Screen
- Product search with real-time filtering
- Category filters (Electronics, Fashion, Food, Home)
- Sort options (Newest, Price, Rating)
- Responsive 2-3 column product grid
- Product cards with ratings

### 📝 Auth Screens
- **Signup:** Name, Email, Password with strength indicator
- **Login:** Email, Password, Remember me, Forgot password link
- **Password Reset:** Email verification, confirmation screen

### 👤 Seller Dashboard
- Subscription status tracker
- Quick stats (Products, Orders, Revenue)
- 4 tabs: Overview, Products, Orders, Settings
- Add product floating button
- Shop settings management

## Design System

### Colors
```dart
// Primary
primaryOrange: #F57C00
darkBlue: #0B1F3A
whatsAppGreen: #25D366

// Status
success: #10B981
error: #DC2626
warning: #F59E0B

// Neutral
textDark: #1F2937
textSecondary: #6B7280
lightBackground: #F4F6F9
```

### Spacing (Base Unit: 4dp)
- xs: 4dp
- sm: 8dp
- md: 12dp
- lg: 16dp
- xl: 24dp
- xxl: 32dp
- xxxl: 48dp

### Typography
- **Heading 1:** 48dp, 700 weight
- **Heading 2:** 32dp, 700 weight
- **Heading 3:** 24dp, 600 weight
- **Body:** 16dp, 400 weight
- **Body Semibold:** 16dp, 600 weight
- **Label:** 12dp, 500 weight

## Validations

### Email
- Must be valid email format (RFC 5322)

### Password
- Minimum 8 characters
- Should include: uppercase, lowercase, number
- Optional: special characters

### Phone Number
- Uganda format: +256XXXXXXXXX or 0XXXXXXXXX
- 10 digits after country code

### Price
- Must be positive number
- Accepts decimal values

## State Management (GetX)

### AuthProvider
```dart
Obx(() => Text(authProvider.currentUser.value?.displayName ?? 'Guest'))
```

### CartProvider
```dart
Obx(() => Text('Items: ${cartProvider.itemCount.value}'))
```

### ProductProvider
```dart
Obx(() => ListView(
  children: productProvider.filteredProducts.map((p) => ProductTile(p)).toList(),
))
```

## Navigation Examples

### Navigate to Signup
```dart
Get.toNamed('/signup')
```

### Navigate with Parameters
```dart
Get.toNamed('/product/123')
```

### Navigate and Replace
```dart
Get.offNamed('/home')
```

## Common Tasks

### Add a New Screen
1. Create file in `lib/screens/feature/feature_screen.dart`
2. Add route in `lib/config/routes.dart`
3. Import in `routes.dart`
4. Define GetPage with transition

### Add a New Provider
1. Create file in `lib/providers/feature_provider.dart`
2. Extend GetxController
3. Define Rx observables
4. Add in RouteGenerator.setupProviders()

### Add a Custom Widget
1. Add to `lib/widgets/custom_widgets.dart`
2. Export from CustomWidgets class
3. Use in screens with CustomWidget()

### Format Code
```bash
flutter format .
```

### Analyze Code
```bash
flutter analyze
```

### Clean Build
```bash
flutter clean
flutter pub get
flutter run
```

## Environment Variables

The app reads from `.env.local` (not committed to git).

**Required for Firebase:**
- FIREBASE_PROJECT_ID
- FIREBASE_API_KEY
- FIREBASE_AUTH_DOMAIN
- FIREBASE_STORAGE_BUCKET

**Optional for Enhanced Features:**
- CLOUDINARY_CLOUD_NAME (for image uploads)
- WHATSAPP_SUPPORT_PHONE (for support link)

Copy from `.env.local.template` and fill in your values.

## Testing

### Run on Device
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_id>
```

### Debug Prints
```dart
print('Debug: $variable');
debugPrint('Info: $message');
```

### Hot Reload
- Press `r` in terminal during flutter run
- Changes to code apply instantly

## Performance Tips

1. Use `const` constructors where possible
2. Wrap expensive widgets with `GetBuilder` not `Obx`
3. Use `ListView.builder` for large lists
4. Cache images with `CachedNetworkImage`
5. Lazy load providers with `lazyPut`

## Troubleshooting

### App won't start
```bash
flutter clean
flutter pub get
flutter run
```

### Firebase connection issues
- Check google-services.json location (android/app/)
- Check GoogleService-Info.plist added to Xcode
- Check .env.local filled with correct Firebase keys

### Navigation errors
- Verify route name in RouteGenerator.routes
- Check Get.toNamed() uses correct route name
- Verify providers are lazy loaded in setupProviders()

### Widget not updating
- Wrap with Obx() for GetX observables
- Use .value getter to access Rx values
- Ensure provider is initialized

## Next Steps

1. **Set up Firebase** (see FIREBASE_SETUP.md)
2. **Run on simulator** (`flutter run -d iPhone`)
3. **Test signup/login flow**
4. **Implement remaining screens:**
   - Product Detail
   - Cart & Checkout
   - Add Product (with image picker)
   - Seller Subscription Management
5. **Firebase integration testing**
6. **Device testing on real devices**

## Resources

- [Flutter Docs](https://flutter.dev/docs)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Firebase Flutter](https://firebase.flutter.dev/)
- [Material Design 3](https://m3.material.io/)

## Support

For issues:
1. Check the FIREBASE_SETUP.md troubleshooting section
2. Review error messages in terminal
3. Check if dependencies are installed (`flutter pub get`)
4. Try clean build (`flutter clean && flutter pub get`)

---

**Happy coding! 🚀**
