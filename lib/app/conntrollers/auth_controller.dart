import 'dart:convert';

import 'package:e_commerce0/features/shared/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController {
  final String _tokenkey = 'access-token';
  final String _userDatakey = 'user-model';
  String? accessToken;
  UserModel? userModel;

  Future<void> saveUserData(UserModel model, String token) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_tokenkey, token);
    await sharedPreferences.setString(_userDatakey, jsonEncode(model.toJson()));
    accessToken = token;
    userModel = model;
  }

  Future<void> loadUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    accessToken = sharedPreferences.getString(_tokenkey);
    userModel = UserModel.fromJson(
        jsonDecode(sharedPreferences.getString(_userDatakey)!),
    );
  }

  Future<bool> isUserAlreadyLoggedIn() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString(_tokenkey);
    return token != null;
    //0R
    // if (token != null) {
    //   return true;
    // } else {
    //   return false;
    // }
  }
  Future<void> clearUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
  }
}
