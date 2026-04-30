import 'package:e_commerce0/app/app_colors.dart';
import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:e_commerce0/features/auth/data/models/sign_up_request_model.dart';
import 'package:e_commerce0/features/auth/presentation/controllers/sign_up_controller.dart';
import 'package:e_commerce0/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:e_commerce0/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:e_commerce0/features/auth/presentation/widget/app_logo.dart';
import 'package:e_commerce0/features/auth/presentation/widget/sign_in_Button.dart';
import 'package:e_commerce0/features/shared/presentation/widgets/centered_circular_progress.dart';
import 'package:e_commerce0/features/shared/presentation/widgets/snack_bar_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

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

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();//validation
  final SignUpController _signUpController = Get.find<SignUpController>();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formkey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  AppLogo(width: 80),
                  const SizedBox(height: 15),
                  Text(
                    context.localization.createNewAccount,
                    style: textTheme.titleLarge, //titlelarge
                  ),
                  const SizedBox(height: 2),
                  Text(
                    context.localization.signupHeadline,
                    style: textTheme.bodyLarge?.copyWith(color: Colors.grey),
                  ), //signUpHeadline
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _emailTEController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: context.localization.email,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email cannot be empty";
                      }
                      if (!value.contains("@gmail.com")) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _firstNameTEController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: context.localization.firstName,
                    ),
                    validator: (String? value) {
                      if (value?.isEmpty ?? true) {
                        return 'Enter a valid fast Name';
                      }
                      return null;
                    },
                  ), //firstName
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _lastNameTEController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: context.localization.lastName,
                    ),
                    validator: (String? value) {
                      if (value?.isEmpty ?? true) {
                        return 'Enter a valid last Name';
                      }
                      return null;
                    },
                  ), //lastName
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _mobileTEController,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: context.localization.mobile,
                    ),
                    validator: (String? value) {
                      if ((value?.length ?? 0) <= 10) {
                        return 'Enter a Valid Mobile';
                      }
                      return null;
                    },
                  ), //mobile
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordTEController,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: context.localization.password,
                    ),
                    validator: (String? value) {
                      if ((value?.length ?? 0) <= 5) {
                        return 'Enter a valid 6 digit password';
                      }
                      return null;
                    },
                  ), //Password
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _addressTEController,
                    decoration: InputDecoration(
                      hintText: context.localization.address,
                    ),
                    validator: (String? value) {
                      if (value?.isEmpty ?? true) {
                        return 'Enter a valid address';
                      }
                      return null;
                    },
                  ), //Address
                  const SizedBox(height: 16),
                  GetBuilder<SignUpController>(
                    builder: (controller) {
                      return Visibility(
                        visible: controller.signUpInProgress == false,
                        replacement: CenteredCircularProgress(),
                        child: FilledButton(
                          onPressed: _onTapSignUpButton,
                          child: Text('Sign Up'),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: _oneTapSignInButton,
                    child: Text(
                      context.localization.signIn,
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSignUpButton() {
    if (_formkey.currentState!.validate()){
      _signUp();
    }
  }
  Future<void> _signUp() async {
    SignUpRequestModel model = SignUpRequestModel(
        firstName: _firstNameTEController.text.trim(),
        lastName: _lastNameTEController.text.trim(),
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text,
        city: _addressTEController.text.trim(),
        phone: _mobileTEController.text.trim()
    );
    final bool isSuccess = await _signUpController.signUp(model);
    if (isSuccess) {
      showSnackBarMessage(context, 'Sign up successful! Please login');
      Navigator.pushNamed(context, VerifyOtpScreen.name,
          arguments: _emailTEController.text.trim());
    } else {
      showSnackBarMessage(context, _signUpController.errorMessage!);
    }
  }

  void _oneTapSignInButton() {
    Navigator.pushNamed(context, SignInScreen.name);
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
