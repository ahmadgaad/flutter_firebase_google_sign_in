import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_validation/core/themes/app_colors.dart';
import 'package:forms_validation/core/themes/app_text_styles.dart';
import 'package:forms_validation/features/auth/presentation/components/sign_in_form.dart';
import 'package:forms_validation/features/auth/presentation/controller/login_cubit.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> key = GlobalKey();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool isObsecurePassword = true;

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        appBar: AppBar(backgroundColor: AppColors.primaryColor),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.lock, size: 100, color: Colors.white),
              SizedBox(height: 50),
              Text("Welcome Back", style: AppTextStyles.font30WhileBold),
              SizedBox(height: 10),
              Text(
                "Sign in to continue",
                style: AppTextStyles.font16GreyRegular.copyWith(
                  color: Colors.grey.withValues(alpha: 0.7),
                ),
              ),
              SizedBox(height: 40),
              SignInForm(
                emailController: _emailController,
                passwordController: _passwordController,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
