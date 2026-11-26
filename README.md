# Manira Store — Mobile App

**WhatsApp-first e-commerce marketplace for Uganda.** A Flutter storefront where customers browse verified seller shops, order products, and complete transactions through WhatsApp deep-linking — with mobile money payments via MarzPay.

> This is the mobile app component of the Manira ecosystem; the web marketplace is a separate repository.

## Overview

Manira Store removes the friction of traditional e-commerce for the Ugandan market. Shoppers explore products and shop fronts without accounts, and place orders that route straight into a WhatsApp chat with the seller. No sign-up barriers, no card requirements — just browse, tap, and buy.

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter / Dart SDK ^3.5 |
| State management | Provider |
| Backend | Firebase (Auth, Firestore, Storage) |
| Payments | MarzPay (mobile money) |
| Ordering | WhatsApp deep-linking |
| Media | Cloudinary |
| Extras | image_picker, cached_network_image, google_fonts, shared_preferences, url_launcher |

## Features

- **Customer** — splash, sign up/login, forgot password, home/market browsing, shop fronts, product detail, WhatsApp ordering, cart
- **Seller** — seller dashboard, product management, MarzPay subscription charging
- **Core services** — Firebase auth & data, WhatsApp order routing, Cloudinary media, MarzPay payments

## Getting Started

```bash
# 1. Get dependencies
flutter pub get

# 2. Launch the app
flutter run

# 3. Run tests
flutter test

# 4. Build release binaries
flutter build apk
flutter build ios
```

### Configuration

- Firebase setup required — see `FIREBASE_SETUP.md`.
- Quick start guide in `QUICK_START.md`.

## Project Structure

```
lib/
├── screens/     # Splash, auth, home/market, shop, product detail, seller dashboard
├── providers/   # Auth, cart, product state
├── models/      # Product, order, user, seller, cart item
├── services/    # Firebase, WhatsApp, Cloudinary, MarzPay
├── widgets/     # Shared UI widgets
├── config/      # App configuration
└── utils/       # Helpers
```

## Target Platforms

Android · iOS

## License

All rights reserved. No license is granted; contact the repository owner for permission.
