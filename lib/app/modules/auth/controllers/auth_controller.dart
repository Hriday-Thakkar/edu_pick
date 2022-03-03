import 'package:edu_pick/domain/models/user_model.dart';
import 'package:edu_pick/services/auth_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  bool isSwitchOn = false;
  final TextEditingController forgotPassEmail = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController signUpemailController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController signUpPasswordController =
      TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  RxBool isLoggingIn = false.obs;

  final List<String> roleList = ['student', 'teacher'];
  RxString currentUserRole = 'student'.obs;

  changeRole(value) {
    isSwitchOn = value;
    update();
  }

  bool validateSignupForm() {
    if (!GetUtils.isEmail(signUpemailController.text)) {
      print('Email is not valid');
      return false;
    }
    return true;
  }

  bool validateLoginForm() {
    if (!GetUtils.isEmail(emailController.text)) {
      print('Email is not valid');
      return false;
    }
    return true;
  }

  Future<void> loginUser() async {
    if (validateLoginForm()) {
      isLoggingIn.value = true;
      await AuthService()
          .loginUserFromAuth(emailController.text, passwordController.text);
      isLoggingIn.value = false;
    }
  }

  Future<void> createUser() async {
    if (validateSignupForm()) {
      final UserModel user = UserModel.fromJson({
        'email': signUpemailController.text,
        'name': nameController.text,
        'phone': phoneNumberController.text,
        'role': currentUserRole.value,
        'balance': 0,
      });
      await AuthService().createAuthUser(user, signUpPasswordController.text);
    }
  }
}
