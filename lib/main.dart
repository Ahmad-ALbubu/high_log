import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:high_log/views/Authview.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/signIn': (context) => const AuthPage(),
        // '/signUp': (context) => const SignUpPage(),
      },
      home: const AuthPage(),
    );
  }
}
