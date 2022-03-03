import 'package:edu_pick/app/controllers/global_controller.dart';
import 'package:edu_pick/app/modules/auth/views/auth_view.dart';
import 'package:edu_pick/app/routes/app_pages.dart';
import 'package:edu_pick/domain/models/user_model.dart';
import 'package:edu_pick/services/database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class AuthService extends GetxService {
  FirebaseAuth auth = FirebaseAuth.instance;

  bool isLoggedIn() => auth.currentUser == null ? false : true;

  Future<void> logoutUser() async {
    await auth.signOut().then((value) {
      Get.find<GlobalController>().currentUser.value = UserModel(
          name: '',
          password: '',
          email: '',
          id: '',
          phone: '',
          createdAt: '',
          role: '');
      Get.offAllNamed(Routes.AUTH);
    });
  }

  Future<void> loginUserFromAuth(String email, String password) async {
    final List<String> userEmails =
        await auth.fetchSignInMethodsForEmail(email);

    if (userEmails.isEmpty) {
      print('user does not exist');
    } else {
      try {
        final authUser = await auth.signInWithEmailAndPassword(
            email: email, password: password);

        final userData = await Database().getUser(authUser.user!.uid);

        Get.find<GlobalController>().currentUser.value = userData;
        Get.offAndToNamed(Routes.HOME);
      } catch (e) {
        print(e);
      }
    }
  }

  Future<void> createAuthUser(UserModel user, String password) async {
    try {
      final List<String> userEmails =
          await auth.fetchSignInMethodsForEmail(user.email ?? '');

      if (userEmails.isNotEmpty) {
        print('User Already Exists');
      } else {
        final authUser = await auth.createUserWithEmailAndPassword(
            email: user.email ?? '', password: password);
        print(authUser.user!.uid);
        user.id = authUser.user!.uid;
        await Database().createUser(user);
        final userData = await Database().getUser(authUser.user!.uid);
        Get.find<GlobalController>().currentUser.value = userData;
        Get.offAndToNamed(Routes.HOME);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> handleForgotPassword(String email) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
      print('Password reset mail sent');
      Get.back();
      Get.snackbar(
        "Password Changed",
        "",
        icon: Icon(Icons.done, color: Colors.green),
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        "Invalid Email",
        "",
        icon: Icon(Icons.done, color: Colors.green),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
