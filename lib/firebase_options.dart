import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('AUREVO starter currently targets Android only.');
    }
    return android;
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB3SyAizd-vGnWmqzYiUEXxN81r-5DXIb4',
    appId: '1:1038993297427:android:09e06b0c3c71d09443efe6',
    messagingSenderId: '1038993297427',
    projectId: 'aurevo-8a599',
    databaseURL: 'https://aurevo-8a599-default-rtdb.firebaseio.com',
    storageBucket: 'aurevo-8a599.firebasestorage.app',
  );
}
