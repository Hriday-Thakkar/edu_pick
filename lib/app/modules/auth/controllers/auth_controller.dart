import 'package:edu_pick/domain/models/user_model.dart';
import 'package:edu_pick/services/auth_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  bool isSwitchOn = false;
  final TextEditingController forgotPassEmail = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController roleController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  changeRole(value) {
    isSwitchOn = value;
    update();
  }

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
        'name': nameController.text,
        'phone': phoneNumberController.text,
        'role': roleController.text,
      });
      await AuthService().createAuthUser(user, passwordController.text);
    }
  }
}
