// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('DefaultFirebaseOptions: web is not configured.');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions: unsupported platform.',
        );
    }
  }

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCUDpIeK95mqKxrzloxin1Tx6Uv9FiI-PQ',
    appId: '1:514728534557:ios:5924dcf8348add1c05dcf4',
    messagingSenderId: '514728534557',
    projectId: 'grajiapp',
    storageBucket: 'grajiapp.firebasestorage.app',
    iosBundleId: 'com.waleedghubara.garaji.driver',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCelh8a2NW4Oo4tv86f3RDX4tjpLLGVc_c',
    appId: '1:514728534557:android:4fd0ff83f81a3f4d05dcf4',
    messagingSenderId: '514728534557',
    projectId: 'grajiapp',
    storageBucket: 'grajiapp.firebasestorage.app',
  );
}
