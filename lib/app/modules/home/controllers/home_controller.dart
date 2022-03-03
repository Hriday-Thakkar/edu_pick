import 'package:edu_pick/app/controllers/global_controller.dart';
import 'package:edu_pick/services/database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  RxBool isLoading = true.obs;

  Future<void> getUserData() async {
    isLoading.value = true;
    Get.find<GlobalController>().currentUser.value =
        await Database().getUser(FirebaseAuth.instance.currentUser!.uid);
    isLoading.value = false;
  }

  @override
  void onInit() async {
    await getUserData();
    super.onInit();
  }
}
