import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:forms_validation/firebase_options.dart';
import 'package:forms_validation/flutter_firebase_google_sign_in_app.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const FlutterFirebaseGoogleSignInApp());
}
