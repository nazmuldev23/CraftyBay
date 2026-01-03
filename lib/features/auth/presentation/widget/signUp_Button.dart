import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
class SignupButton extends StatelessWidget {
  const SignupButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
        style: FilledButton.styleFrom(
            fixedSize: Size.fromWidth(double.maxFinite),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)
            ),
            padding: EdgeInsets.symmetric(vertical: 12),
            textStyle: TextStyle(fontSize: 16,color: Colors.white),
            backgroundColor: AppColors.themeColor
        ),
        onPressed: _onTapSignUpButton,
        child: Text(context.localization.signUp));
  }
}

void _onTapSignUpButton() {}
