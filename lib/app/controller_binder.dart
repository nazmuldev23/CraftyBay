import 'package:e_commerce0/app/conntrollers/auth_controller.dart';
import 'package:e_commerce0/app/set_up_network_client.dart';
import 'package:e_commerce0/features/auth/presentation/controllers/sign_in_controller.dart';
import 'package:e_commerce0/features/auth/presentation/controllers/sign_up_controller.dart';
import 'package:e_commerce0/features/auth/presentation/controllers/verify_otp_controller.dart';
import 'package:e_commerce0/features/home/presentation/controllers/main_nav_controller.dart';
import 'package:get/get.dart';

class ControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController());
    Get.put(MainNavController());
    Get.put(setUpNetworkClient());
    Get.put(SignUpController());
    Get.put(VerifyOtpController());
    Get.put(SignInController());
  }

}