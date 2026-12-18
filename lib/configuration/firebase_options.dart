import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example configuration for RWA TYPE 5 EAST KIDWAI NAGAR application.
/// Replace placeholder keys with your actual Firebase Console configuration keys.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyA_KidwaiConnect_WebApiKeyPlaceholder',
    appId: '1:123456789012:web:abcdef123456',
    messagingSenderId: '123456789012',
    projectId: 'kidwai-connect-rwa',
    authDomain: 'kidwai-connect-rwa.firebaseapp.com',
    storageBucket: 'kidwai-connect-rwa.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA_KidwaiConnect_AndroidApiKeyPlaceholder',
    appId: '1:123456789012:android:abcdef123456',
    messagingSenderId: '123456789012',
    projectId: 'kidwai-connect-rwa',
    storageBucket: 'kidwai-connect-rwa.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyA_KidwaiConnect_IosApiKeyPlaceholder',
    appId: '1:123456789012:ios:abcdef123456',
    messagingSenderId: '123456789012',
    projectId: 'kidwai-connect-rwa',
    storageBucket: 'kidwai-connect-rwa.appspot.com',
    iosBundleId: 'com.kidwai.rwa.kidwaiConnect',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyA_KidwaiConnect_MacosApiKeyPlaceholder',
    appId: '1:123456789012:ios:abcdef123456',
    messagingSenderId: '123456789012',
    projectId: 'kidwai-connect-rwa',
    storageBucket: 'kidwai-connect-rwa.appspot.com',
    iosBundleId: 'com.kidwai.rwa.kidwaiConnect',
  );
}
