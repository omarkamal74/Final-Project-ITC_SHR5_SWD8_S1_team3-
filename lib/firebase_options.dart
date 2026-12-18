import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDeeVaxs6hOPy_S2xokduSvbx3X_m6kxGc',
    appId: '1:407896378463:web:ec5cbff95015a9c39adfea',
    messagingSenderId: '407896378463',
    projectId: 'home-maintenance-services-app',
    authDomain: 'home-maintenance-services-app.firebaseapp.com',
    storageBucket: 'home-maintenance-services-app.firebasestorage.app',
    measurementId: 'G-7SKEYD1JBW',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBGpD6Pt_cjbSaX79z4hqcfX46wCFOVByk',
    appId: '1:407896378463:android:017357535b09b3659adfea',
    messagingSenderId: '407896378463',
    projectId: 'home-maintenance-services-app',
    storageBucket: 'home-maintenance-services-app.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBzrE0lh2S9Toj_B5UPs0xc0RbIN_13RGE',
    appId: '1:407896378463:ios:2570d9daf6ced5f09adfea',
    messagingSenderId: '407896378463',
    projectId: 'home-maintenance-services-app',
    storageBucket: 'home-maintenance-services-app.firebasestorage.app',
    iosBundleId: 'com.example.finalProject',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBzrE0lh2S9Toj_B5UPs0xc0RbIN_13RGE',
    appId: '1:407896378463:ios:2570d9daf6ced5f09adfea',
    messagingSenderId: '407896378463',
    projectId: 'home-maintenance-services-app',
    storageBucket: 'home-maintenance-services-app.firebasestorage.app',
    iosBundleId: 'com.example.finalProject',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDeeVaxs6hOPy_S2xokduSvbx3X_m6kxGc',
    appId: '1:407896378463:web:bdcecff2a226ff339adfea',
    messagingSenderId: '407896378463',
    projectId: 'home-maintenance-services-app',
    authDomain: 'home-maintenance-services-app.firebaseapp.com',
    storageBucket: 'home-maintenance-services-app.firebasestorage.app',
    measurementId: 'G-KDX1C79J5D',
  );
}
