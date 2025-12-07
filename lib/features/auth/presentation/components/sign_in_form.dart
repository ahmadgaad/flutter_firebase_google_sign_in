import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_validation/core/themes/app_text_styles.dart';
import 'package:forms_validation/core/widgets/custom_text_from_field.dart';
import 'package:forms_validation/features/auth/presentation/controller/login_cubit.dart';
import 'package:forms_validation/features/home/presentation/screens/home_screen.dart';

import '../controller/login_states.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({
    super.key,
    required TextEditingController emailController,
    required TextEditingController passwordController,
  }) : _emailController = emailController,
       _passwordController = passwordController;

  final TextEditingController _emailController;
  final TextEditingController _passwordController;

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Form(
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {},
        builder: (context, state) {
          log("build just this widget");
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Email", style: AppTextStyles.font16WhiteBold),
              SizedBox(height: 8),
              CustomTextFormField(
                controller: widget._emailController,
                hint: Text(
                  "Enter your Email",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Text("Password", style: AppTextStyles.font16WhiteBold),
              SizedBox(height: 8),
              CustomTextFormField(
                controller: widget._passwordController,
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.visibility_off_outlined,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
                hint: Text(
                  "Enter your Password",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ),
              SizedBox(height: 22),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  textStyle: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  minimumSize: Size(double.infinity, 55),
                ),
                onPressed: () {},
                child: Text("Sign In"),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      color: Colors.white.withValues(alpha: 0.5),
                      height: 1,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text("OR", style: TextStyle(color: Colors.white)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      color: Colors.white.withValues(alpha: 0.5),
                      height: 1,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              isLoading
                  ? Align(child: CircularProgressIndicator(color: Colors.white))
                  : OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        textStyle: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        minimumSize: Size(double.infinity, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          isLoading = true;
                        });
                        FirebaseAuth.instance
                            .signInWithProvider(GoogleAuthProvider())
                            .then((value) {
                              log("$value");
                              log("User Signed in with Google");
                              if (context.mounted) {
                                setState(() {
                                  isLoading = false;
                                });
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) {
                                      return HomeScreen(
                                        title: value.user?.email ?? "No Name",
                                      );
                                    },
                                  ),
                                );
                              }
                            })
                            .catchError((error) {
                              log("$error");
                              log("Error Signing in with Google: $error");
                            });
                      },
                      label: Text("Contine with Google"),
                      icon: Image.asset(
                        "assets/images/google.png",
                        width: 24,
                        height: 24,
                      ),
                    ),
            ],
          );
        },
      ),
    );
  }
}
