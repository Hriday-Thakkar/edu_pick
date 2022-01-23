import 'package:edu_pick/domain/models/user_model.dart';
import 'package:edu_pick/services/auth_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final TextEditingController emailController =
      TextEditingController(text: 'hriday.thakkar@gmail.com');
  final TextEditingController passwordController =
      TextEditingController(text: '12345678');

  bool validateSignupForm() {
    if (!GetUtils.isEmail(emailController.text)) {
      print('Email is not valid');
      return false;
    }
    return true;
  }

  Future<void> loginUser() async {
    if (validateSignupForm()) {
      await AuthService()
          .loginUserFromAuth(emailController.text, passwordController.text);
    }
  }

  Future<void> createUser() async {
    if (validateSignupForm()) {
      final UserModel user = UserModel.fromJson({
        'email': emailController.text,
        'name': 'Narayan Vyas',
        'phone': '',
        'role': 'student',
        'gender': ''
      });
      await AuthService().createAuthUser(user, passwordController.text);
    }
  }
}
