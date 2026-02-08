import 'package:e_commerce0/app/app_colors.dart';
import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:e_commerce0/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:e_commerce0/features/auth/presentation/widget/app_logo.dart';
import 'package:e_commerce0/features/auth/presentation/widget/sign_in_Button.dart';
import 'package:flutter/material.dart';

import '../widget/login_Button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign-up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _firstNameTEController = TextEditingController();
  final TextEditingController _lastNameTEController = TextEditingController();
  final TextEditingController _mobileTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  final TextEditingController _addressTEController = TextEditingController();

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
                AppLogo(width: 80),
                const SizedBox(height: 15),
                Text(
                context.localization.createNewAccount,
                  style: textTheme.titleLarge, //titlelarge
                ),
                const SizedBox(height: 2),
                Text(
                  context.localization.signupHeadline,
                  style: textTheme.bodyLarge?.copyWith(
                    color: Colors.grey
                  ),
                ),//signUpHeadline
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailTEController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(hintText: context.localization.email),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _firstNameTEController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(hintText: context.localization.firstName),
                ), //firstName
                const SizedBox(height: 8),
                TextFormField(
                  controller: _lastNameTEController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(hintText: context.localization.lastName),
                ),//lastName
                const SizedBox(height: 8),
                TextFormField(
                  controller: _mobileTEController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(hintText: context.localization.mobile),
                ),//mobile
                const SizedBox(height: 8),
                TextFormField(
                  controller: _passwordTEController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(hintText: context.localization.password),
                ),//Password
                const SizedBox(height: 8),
                TextFormField(
                  controller: _addressTEController,
                  decoration: InputDecoration(hintText: context.localization.address),
                ),//Address
                const SizedBox(height: 16),
                FilledButton(
                    onPressed: _onTapSignUpButton,
                    child: Text('Sign Up'),
                ),
                const SizedBox(height: 10,),
                TextButton(onPressed: _oneTapSignInButton,
                    child: Text(context.localization.signIn,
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


  void _onTapSignUpButton(){
    Navigator.pushNamed(context, VerifyOtpScreen.name);
  }


  void _oneTapSignInButton() {
    Navigator.pop(context);
  }



  @override
  void dispose() {
    _emailTEController.dispose();
    _firstNameTEController.dispose();
    _lastNameTEController.dispose();
    _mobileTEController.dispose();
    _passwordTEController.dispose();
    _addressTEController.dispose();
    super.dispose();
  }
}

