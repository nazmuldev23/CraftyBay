import 'package:e_commerce0/app/urls.dart';
import 'package:e_commerce0/core/models/network_response.dart';
import 'package:e_commerce0/core/sercices/network_caller.dart';
import 'package:e_commerce0/features/auth/data/models/sign_in_request_model.dart';
import 'package:e_commerce0/features/auth/data/models/sign_up_request_model.dart';
import 'package:get/get.dart';

import '../../../shared/data/models/user_model.dart';

class SignInController extends GetxController {
  bool _SignInProgress = false;

  String? _errorMessage;
  UserModel? _userModel;
  String? _accessToken;

  String? get errorMessage => _errorMessage;

  bool get signInProgress => _SignInProgress;

  UserModel? get userModel => _userModel;

  String? get accessToken => _accessToken;

  Future<bool> signIn(SignInRequestModel model) async {
    bool isSuccess = false;
    _SignInProgress = true;
    update();
    final NetworkResponse response = await Get.find<NetworkCaller>()
        .postRequest(url: Urls.signInUrl, body: model.toJson());

    if (response.isSuccess) {
      _errorMessage = null;
      _userModel = UserModel.fromJson(response.body!['data']['user']);
      _accessToken = response.body!['data']['token'];
      isSuccess = true;
    } else {
      _errorMessage = response.body?['msg'] ?? response.errorMessage;
    }
    _SignInProgress = false;
    update();
    return isSuccess;
  }
}
