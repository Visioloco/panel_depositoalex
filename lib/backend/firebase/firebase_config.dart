import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCgaHHNx9doVj7UQShsiLPKW58y7jvKBvU",
            authDomain: "deposito-alex.firebaseapp.com",
            projectId: "deposito-alex",
            storageBucket: "deposito-alex.firebasestorage.app",
            messagingSenderId: "449547587891",
            appId: "1:449547587891:web:c390b4bd207df898caae46",
            measurementId: "G-9BRCHDWWLE"));
  } else {
    await Firebase.initializeApp();
  }
}
