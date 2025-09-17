import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBeJ6b60IX9S-U_emnC7wwQHgw-kQoZfx8",
            authDomain: "smudger-a6a27.firebaseapp.com",
            projectId: "smudger-a6a27",
            storageBucket: "smudger-a6a27.firebasestorage.app",
            messagingSenderId: "1001378498202",
            appId: "1:1001378498202:web:d0e64671773229ea664123"));
  } else {
    await Firebase.initializeApp();
  }
}
