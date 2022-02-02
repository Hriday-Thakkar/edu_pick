import 'package:edu_pick/domain/models/user_model.dart';
import 'package:get/get.dart';

class GlobalController extends GetxController {
  Rx<UserModel> currentUser = UserModel(
          name: '',
          password: '',
          email: '',
          id: '',
          phone: '',
          createdAt: '',
          role: '')
      .obs;
}
