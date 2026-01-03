import 'package:e_commerce0/app/app_colors.dart';
import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:e_commerce0/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:e_commerce0/features/auth/presentation/widget/app_logo.dart';
import 'package:flutter/material.dart';

import '../widget/login_Button.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  static const String name = '/verify-otp';

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 60),
                AppLogo(width: 100),
                SizedBox(height: 15),
                Text(
                context.localization.enterOtpCode,
                  style: textTheme.titleLarge, //titlelarge
                ),//Enter OTP Code
                SizedBox(height: 2),
                Text(
                  context.localization.loginHeadline,
                  style: textTheme.bodyLarge?.copyWith(
                    color: Colors.grey
                  ),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _emailTEController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(hintText: context.localization.email),
                ), //Email
                const SizedBox(height: 8),
                TextFormField(
                  controller: _passwordTEController,
                  decoration: InputDecoration(hintText: context.localization.password),
                ), //password
                const SizedBox(height: 16),
                LoginButton(),
                const SizedBox(height: 10),
                TextButton(onPressed: _oneTapSignUpButton,
                    child: Text(context.localization.signUp,
                      style: TextStyle(
                          fontSize: 16,
                          ),
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _oneTapSignUpButton() {
    Navigator.pushNamed(context, SignUpScreen.name);
  }



  @override
  void dispose() {
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}

