# Firebase Setup Guide for Manira Store

## Prerequisites
- Firebase Project created at [console.firebase.google.com](https://console.firebase.google.com)
- Project Name: `manira-store-dev`
- Email: Your Firebase account email

## Step-by-Step Setup

### 1. Android Configuration

#### 1.1 Download google-services.json
1. Go to Firebase Console → Project Settings
2. Under "Your apps" section, click the Android app
3. Click "Download google-services.json"
4. Place the file at: `android/app/google-services.json`

#### 1.2 Update android/build.gradle
Add Google Services plugin:
```gradle
buildscript {
  dependencies {
    classpath 'com.google.gms:google-services:4.3.15'
  }
}
```

#### 1.3 Update android/app/build.gradle
Add at the end of the file:
```gradle
apply plugin: 'com.google.gms.google-services'
```

### 2. iOS Configuration

#### 2.1 Download GoogleService-Info.plist
1. Go to Firebase Console → Project Settings
2. Under "Your apps" section, click the iOS app
3. Click "Download GoogleService-Info.plist"
4. In Xcode, open `ios/Runner.xcworkspace`
5. Right-click "Runner" folder → "Add Files to Runner"
6. Select downloaded `GoogleService-Info.plist`
7. Make sure "Copy items if needed" is checked

#### 2.2 Update ios/Podfile
Uncomment or add the following in ios/Podfile (after `platform :ios, '11.0'`):
```ruby
post_install do |installer|
  installer.pods_project.targets.each do |target|
    flutter_additional_ios_build_settings(target)
  end
end
```

#### 2.3 Install iOS dependencies
```bash
cd ios
pod install --repo-update
cd ..
```

### 3. Environment Variables

#### 3.1 Copy .env.local template
```bash
cp .env.local.template .env.local
```

#### 3.2 Fill in the following values in `.env.local`:

**From Firebase Console:**
- `FIREBASE_PROJECT_ID`: Your project ID
- `FIREBASE_API_KEY`: Web API Key (Settings → General)
- `FIREBASE_AUTH_DOMAIN`: Your authentication domain
- `FIREBASE_STORAGE_BUCKET`: Your storage bucket
- `FIREBASE_MESSAGING_SENDER_ID`: Sender ID from Cloud Messaging
- `FIREBASE_APP_ID`: App ID from Settings

**Cloudinary (Optional, for image uploads):**
- `CLOUDINARY_CLOUD_NAME`: Your Cloudinary cloud name
- `CLOUDINARY_API_KEY`: Your Cloudinary API key
- `CLOUDINARY_API_SECRET`: Your Cloudinary API secret
- `CLOUDINARY_UPLOAD_PRESET`: Create in Cloudinary console

**WhatsApp:**
- `WHATSAPP_SUPPORT_PHONE`: Support phone number (format: +256XXXXXXXXX)

### 4. Firebase Project Setup

#### 4.1 Enable Authentication
1. Firebase Console → Authentication
2. Click "Get started"
3. Enable "Email/Password" sign-in method

#### 4.2 Create Firestore Database
1. Firebase Console → Firestore Database
2. Click "Create database"
3. Start in Test mode (for development)
4. Select a region (closest to Uganda: Europe - Frankfurt or US - South Carolina)

#### 4.3 Create Firestore Collections
The app expects these collections (auto-created on first write):
- `users` - User profiles
- `products` - Product listings
- `sellers` - Seller profiles
- `orders` - Customer orders
- `reviews` - Product reviews

#### 4.4 Configure Storage
1. Firebase Console → Storage
2. Click "Get started"
3. Start in Test mode
4. This is for image uploads

#### 4.5 Set Firestore Security Rules (Important!)
Go to Firestore → Rules and update:
```firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
    
    // Allow public read of products
    match /products/{document=**} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    // Allow public read of sellers
    match /sellers/{document=**} {
      allow read: if true;
      allow write: if request.auth.uid == resource.data.uid;
    }
  }
}
```

### 5. Testing

#### 5.1 Android Testing
```bash
flutter run -t lib/main.dart
```

#### 5.2 iOS Testing
```bash
flutter run -t lib/main.dart
```

#### 5.3 Web Testing (Optional)
```bash
flutter run -d chrome -t lib/main.dart
```

### 6. Troubleshooting

**Firebase not connecting:**
- Check `google-services.json` is in correct location
- Check `GoogleService-Info.plist` is added to Xcode
- Run `flutter clean && flutter pub get`
- Delete build folders: `rm -rf build ios/Pods`

**Google Services plugin error:**
- Ensure `com.google.gms:google-services` version is compatible with your Firebase SDK version
- Check `android/app/build.gradle` has the plugin applied

**Podfile issues (iOS):**
- Run `cd ios && pod install --repo-update && cd ..`
- Delete Pods folder and run again if issues persist

**Emulator/Device not found:**
- For Android: Run `flutter devices` and check emulator is running
- For iOS: Open `ios/Runner.xcworkspace` in Xcode and run from there

## Next Steps

1. Create test user accounts in Firebase Console
2. Test signup/login flow
3. Add sample products to Firestore
4. Test product listing and cart functionality
5. Test seller dashboard

## Security Notes

⚠️ **Important:** 
- Never commit `.env.local` to git (added to .gitignore)
- Keep API keys confidential
- In production, use proper security rules in Firestore
- Consider using Firebase Emulator Suite for testing

## Additional Resources

- [Firebase Docs](https://firebase.google.com/docs)
- [FlutterFire Docs](https://firebase.flutter.dev/)
- [Firebase Security Rules](https://firebase.google.com/docs/firestore/security/get-started)
