import 'dart:async';

import 'package:e_commerce0/app/app_colors.dart';
import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:e_commerce0/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:e_commerce0/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:e_commerce0/features/auth/presentation/widget/app_logo.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../widget/login_Button.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  static const String name = '/verify-otp';

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final TextEditingController _otpTEController = TextEditingController();
  static const int _startTime = 30;
  int _timeLeft = _startTime;
  Timer? _timer;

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
                  length: 6,
                  obscureText: false,
                  keyboardType: TextInputType.number,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(6)
                  ),
                  animationType: AnimationType.fade,
                  animationDuration: Duration(milliseconds: 300),
                  appContext: context,
                  controller: _otpTEController,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _oneTapVerifyButton,
                  child: Text('Verify'),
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
    );
  }

  void _oneTapVerifyButton() {
    Navigator.pushNamed(context, SignUpScreen.name);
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

