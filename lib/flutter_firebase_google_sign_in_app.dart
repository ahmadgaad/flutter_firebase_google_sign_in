import 'package:flutter/material.dart';
import 'package:forms_validation/features/auth/presentation/screens/login_screen.dart';

class FlutterFirebaseGoogleSignInApp extends StatelessWidget {
  const FlutterFirebaseGoogleSignInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Cairo'),
      home: LoginScreen(),
    );
  }
}
