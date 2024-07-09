import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:mysanji_vendor_app/firebase_options.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyAjcG2mtUXvpyWjyueoXh3d6oKKDLoXILE',
        appId: '1:315868793223:web:5d72e84b6fac5e3bcb2b22',
        messagingSenderId: '315868793223',
        projectId: 'mysanji-dev',
        authDomain: 'mysanji-dev.firebaseapp.com',
        storageBucket: 'mysanji-dev.appspot.com',
      ),
    );
  } else {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
}
