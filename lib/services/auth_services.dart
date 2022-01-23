import 'package:edu_pick/domain/models/user_model.dart';
import 'package:edu_pick/services/database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class AuthService extends GetxService {
  FirebaseAuth auth = FirebaseAuth.instance;
  Future<void> loginUserFromAuth(String email, String password) async {
    final List<String> userEmails =
        await auth.fetchSignInMethodsForEmail(email);

    if (userEmails.isEmpty) {
      print('user does not exist');
    } else {
      final authUser = await auth.signInWithEmailAndPassword(
          email: email, password: password);

      final userData = await Database().getUser(authUser.user!.uid);

      print(userData.toJson());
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
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> handleForgotPassword(String email) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
      print('Password reset mail sent');
    } catch (e) {
      print('Email Does Not Exists');
    }
  }
}
