import 'package:e_commerce0/app/extensions/localization_extension.dart';
import 'package:e_commerce0/app/utils/app_version_service.dart';
import 'package:e_commerce0/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:e_commerce0/features/shared/presentation/screens/bottom_nav_holder_screen.dart';
import 'package:flutter/material.dart';

import '../widget/app_logo.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String name = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _moveToNextScreen();
  }

  Future<void> _moveToNextScreen() async{
    await Future.delayed(Duration(seconds: 5));
    Navigator.pushReplacementNamed(context, BottomNavHolderScreen.name);//SignInScreen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(50),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Spacer(),
              AppLogo(),
              Spacer(),
              CircularProgressIndicator(color: Colors.teal,),
              SizedBox(height: 8,),
              Text('${context.localization.version} '
                  '${AppVersionService.currentAppVersion}'),


            ],
          ),
        ),
      ),
    );
  }
}

