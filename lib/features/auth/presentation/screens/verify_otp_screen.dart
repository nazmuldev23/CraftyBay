import 'dart:async';

import 'package:e_commerce0/app/app_colors.dart';
import 'package:e_commerce0/app/conntrollers/auth_controller.dart';
import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:e_commerce0/features/auth/data/models/verify_otp_request_model.dart';
import 'package:e_commerce0/features/auth/presentation/controllers/verify_otp_controller.dart';
import 'package:e_commerce0/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:e_commerce0/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:e_commerce0/features/auth/presentation/widget/app_logo.dart';
import 'package:e_commerce0/features/home/presentation/screens/home_screen.dart';
import 'package:e_commerce0/features/shared/presentation/screens/bottom_nav_holder_screen.dart';
import 'package:e_commerce0/features/shared/presentation/widgets/snack_bar_message.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../widget/login_Button.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key, required this.email});

  static const String name = '/verify-otp';

  final String email;

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final TextEditingController _otpTEController = TextEditingController();
  final VerifyOtpController _verifyOtpController = Get.find<VerifyOtpController>();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  static const int _startTime = 30;
  int _timeLeft = _startTime;
  Timer? _timer;
  String? otpError;

  @override
  void initState() {
    super.initState();
    _startOtpTimer();
  }
  void _startOtpTimer() {
    _timer?.cancel();
    setState(() {
      _timeLeft = _startTime;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        setState(() {
          _timeLeft--;
        });
      } else {
        timer.cancel();
      }
    });
  }
  //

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
                  context.localization.enterOtpCode,
                    style: textTheme.titleLarge, //titlelarge
                  ),//Enter OTP Code
                  SizedBox(height: 2),
                  Text(
                    'Enter your 6 digit otp',
                    style: textTheme.bodyLarge?.copyWith(
                      color: Colors.grey
                    ),
                  ),
                  const SizedBox(height: 15),

                  PinCodeTextField(
                    length: 4,
                    obscureText: false,
                    keyboardType: TextInputType.number,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(6),
                      // fieldHeight: 50,
                      // fieldWidth: 50,
                    ),
                    animationType: AnimationType.fade,
                    animationDuration: const Duration(milliseconds: 300),
                    appContext: context,
                    controller: _otpTEController,

                    onChanged: (value) {
                      setState(() {
                        if (value.length != 4) {
                          otpError = "Enter a valid 4 digit OTP";
                        } else {
                          otpError = null;
                        }
                      });
                    },

                    validator: (value) {
                      if (value == null || value.length != 4) {
                        return ""; // default error hide
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8,),
                  if (otpError != null)
                    Center(
                      child: Text(
                        otpError!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                        ),
                      ),
                    ),


                  // PinCodeTextField(
                  //   length: 6,
                  //   obscureText: false,
                  //   keyboardType: TextInputType.number,
                  //   pinTheme: PinTheme(
                  //     shape: PinCodeFieldShape.box,
                  //     borderRadius: BorderRadius.circular(6)
                  //   ),
                  //   animationType: AnimationType.fade,
                  //   animationDuration: Duration(milliseconds: 300),
                  //   appContext: context,
                  //   controller: _otpTEController,
                  //   validator: (String? value) {
                  //       if ((value?.length ?? 0) <= 5) {
                  //         return 'Enter a valid OTP';
                  //       }
                  //       return null;
                  //     },
                  // ),
                  const SizedBox(height: 16),
                  GetBuilder<VerifyOtpController>(
                    builder: (controller) {
                      return Visibility(
                        visible: controller.verifyOtpInProgress == false,
                        replacement: CircularProgressIndicator(),
                        child: FilledButton(
                          onPressed: _oneTapVerifyButton,
                          child: Text('Verify'),
                        ),
                      );
                    }
                  ),
                  const SizedBox(height: 10),
                  TextButton(onPressed: _oneTapBackToLoginButton,
                      child: Text('back to login',
                        style: TextStyle(
                            fontSize: 16,
                            ),
                      )
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _timeLeft > 0
                        ? 'The code will expire in ${_timeLeft}s'
                        : 'Resend Code',
                    style: textTheme.bodyLarge?.copyWith(
                      color: _timeLeft > 0 ? Colors.grey : Colors.red,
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

  void _oneTapVerifyButton() {
    if(_formkey.currentState!.validate()) {
      setState(() {
        otpError = null;
      });
      _verifyOtp();
      //Navigator.pushNamed(context, SignUpScreen.name);
    } else {
      setState(() {
        otpError = 'Enter a valid 6 digit OTP';
      });
    }
    // if (_formkey.currentState!.validate()){
    //   Navigator.pushNamed(context, SignUpScreen.name);
    // }
    //Navigator.pushNamed(context, SignUpScreen.name);
  }

  Future<void> _verifyOtp() async {
    VerifyOtpRequestModel model = VerifyOtpRequestModel(email: widget.email, otp: _otpTEController.text);
    final bool isSuccess = await _verifyOtpController.verifyOtp(model);
    if (isSuccess) {
      //Navigator.pushNamed(context, HomeScreen.name);
      await Get.find<AuthController>().saveUserData(_verifyOtpController.userModel!, _verifyOtpController.accessToken!);
      // Cache user data
      Navigator.pushNamedAndRemoveUntil(context, BottomNavHolderScreen.name, (predicate) => false);
      //Navigator to home
    } else {
      showSnackBarMessage(context, _verifyOtpController.errorMessage!);
    }
  }

  void _oneTapBackToLoginButton() {
    Navigator.pushNamedAndRemoveUntil(context, SignInScreen.name, (p) => false);
  }



  @override
  void dispose() {
    _timer?.cancel();
    _otpTEController.dispose();
    super.dispose();
  }
}

