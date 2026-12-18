# DEPLOYMENT GUIDE
**RWA TYPE 5 EAST KIDWAI NAGAR - DIGITAL COMMUNITY APPLICATION**

This document provides step-by-step instructions for deploying the **Kidwai Connect** application to Google Play Store (Android) and Apple App Store (iOS).

---

## 1. ANDROID DEPLOYMENT (Google Play Store)

### 1.1 Generate Keystore
```bash
keytool -genkey -v -keystore c:\Users\lenovo\upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

### 1.2 Configure `android/key.properties`
Create a file named `android/key.properties`:
```properties
storePassword=<your-password>
keyPassword=<your-password>
keyAlias=upload
storeFile=c:/Users/lenovo/upload-keystore.jks
```

### 1.3 Build Release Android App Bundle (AAB)
```bash
flutter build appbundle --release
```
The output file will be generated at:
`build/app/outputs/bundle/release/app-release.aab`

### 1.4 Google Play Console Upload
1. Log into [Google Play Console](https://play.google.com/console).
2. Create app entry: **Kidwai Connect - Type 5 East Kidwai Nagar**.
3. Complete Store Listing, Privacy Policy URL, Content Rating, and Target Audience.
4. Upload `app-release.aab` under Production / Testing track.
5. Submit for Review.

---

## 2. iOS DEPLOYMENT (Apple App Store)

### 2.1 Xcode Configuration
1. Open the `ios/Runner.xcworkspace` in Xcode on macOS.
2. Select **Runner** target -> **Signing & Capabilities**.
3. Select your Apple Developer Team.
4. Set Bundle Identifier: `com.kidwai.rwa.kidwaiConnect`.

### 2.2 Build iOS IPA / Archive
```bash
flutter build ipa --release
```

### 2.3 Upload via App Store Connect / Transporter
1. Open Xcode -> Product -> Archive.
2. Select the latest build and click **Validate App**.
3. Click **Distribute App** -> Upload to App Store Connect.
4. Submit build for App Store Review.

---

## 3. FIREBASE DEPLOYMENT (Security Rules & Indexes)

### Deploy Firestore Security Rules & Indexes
```bash
firebase deploy --only firestore:rules
```

### Deploy Storage Security Rules
```bash
firebase deploy --only storage:rules
```
