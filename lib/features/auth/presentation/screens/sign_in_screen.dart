import 'package:e_commerce0/app/app_colors.dart';
import 'package:e_commerce0/app/conntrollers/auth_controller.dart';
import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:e_commerce0/features/auth/data/models/sign_in_request_model.dart';
import 'package:e_commerce0/features/auth/presentation/controllers/sign_in_controller.dart';
import 'package:e_commerce0/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:e_commerce0/features/auth/presentation/widget/app_logo.dart';
import 'package:e_commerce0/features/shared/presentation/widgets/centered_circular_progress.dart';
import 'package:e_commerce0/features/shared/presentation/widgets/snack_bar_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../shared/presentation/screens/bottom_nav_holder_screen.dart';
import '../widget/login_Button.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const String name = '/sign-in';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final SignInController _signInController = Get.find<SignInController>();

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
                  const SizedBox(height: 60),
                  AppLogo(width: 100),
                  SizedBox(height: 15),
                  Text(
                  context.localization.welcomeBack,
                    style: textTheme.titleLarge, //titlelarge
                  ),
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
                    validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email cannot be empty";
                        }
                        if (!value.contains("@gmail.com")) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                  ), //Email
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordTEController,
                    decoration: InputDecoration(hintText: context.localization.password),
                    validator: (String? value) {
                      if ((value?.length ?? 0) <= 5) {
                        return 'Enter a valid 6 digit password';
                      }
                      return null;
                    },
                  ), //password
                  const SizedBox(height: 16),
                  GetBuilder<SignInController>(
                      builder: (_) {
                        return Visibility(
                          visible: _signInController.signInProgress == false,
                          replacement: CenteredCircularProgress(),
                          child: FilledButton(
                            onPressed: _onTapSignInButton,
                            child: Text('Sign in'),
                          ),
                        );
                      },
                  ),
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
      ),
    );
  }

  void _oneTapSignUpButton() {
    Navigator.pop(context);
  }

  void _onTapSignInButton() {
    if (_formkey.currentState!.validate()){
      _signIn();
    }
  }
  Future<void> _signIn() async {
    SignInRequestModel model = SignInRequestModel(
        email: _emailTEController.text.trim(),
        password: _passwordTEController.text.trim(),
    );
    bool isSuccess = await _signInController.signIn(model);
    if (isSuccess) {
      await Get.find<AuthController>().saveUserData(
          _signInController.userModel!, _signInController.accessToken!);
      Navigator.pushNamedAndRemoveUntil(
          context, BottomNavHolderScreen.name, (predicate) => false);
    } else {
      showSnackBarMessage(context, _signInController.errorMessage??'Login failed! try again ');
    }
  }



  @override
  void dispose() {
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}

