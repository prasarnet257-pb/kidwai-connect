import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Configured for RWA TYPE 5 EAST KIDWAI NAGAR application.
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
          'DefaultFirebaseOptions have not been configured for windows.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBTPL3ZmD5DHD3_Ete9WTaRLZrd8Ve0h8c',
    appId: '1:472382079963:web:68ada6277462b2c4d71dfe',
    messagingSenderId: '472382079963',
    projectId: 'kidwai-connect-rwa',
    authDomain: 'kidwai-connect-rwa.firebaseapp.com',
    storageBucket: 'kidwai-connect-rwa.firebasestorage.app',
    measurementId: 'G-HDP8N74ZT7',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBTPL3ZmD5DHD3_Ete9WTaRLZrd8Ve0h8c',
    appId: '1:472382079963:android:abcdef123456',
    messagingSenderId: '472382079963',
    projectId: 'kidwai-connect-rwa',
    storageBucket: 'kidwai-connect-rwa.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyABGLBHbCG8DBSmgVA4BQwsWsEAPP4K9hw',
    appId: '1:472382079963:ios:bafb4ac6fdfa630fd71dfe',
    messagingSenderId: '472382079963',
    projectId: 'kidwai-connect-rwa',
    storageBucket: 'kidwai-connect-rwa.firebasestorage.app',
    iosBundleId: 'com.kidwai.rwa.kidwaiConnect',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyABGLBHbCG8DBSmgVA4BQwsWsEAPP4K9hw',
    appId: '1:472382079963:ios:bafb4ac6fdfa630fd71dfe',
    messagingSenderId: '472382079963',
    projectId: 'kidwai-connect-rwa',
    storageBucket: 'kidwai-connect-rwa.firebasestorage.app',
    iosBundleId: 'com.kidwai.rwa.kidwaiConnect',
  );
}
