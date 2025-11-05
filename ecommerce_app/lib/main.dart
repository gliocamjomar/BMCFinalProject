import 'package:flutter/material.dart';
// 1. Import the Firebase core package
import 'package:firebase_core/firebase_core.dart';
// 2. Import the auto-generated Firebase options file
import 'firebase_options.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';

void main() async { // 1. Make the 'main' function asynchronous

  // 2. Ensure Flutter is ready before calling native code
  WidgetsFlutterBinding.ensureInitialized();

  // 3. Initialize Firebase
  await Firebase.initializeApp(
    // 4. Use the options from our generated file
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 5. Run the app (this line is already here)
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // ...
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ...
      // 2. Change the home to AuthWrapper
      home: const AuthWrapper(),
    );
  }
}


