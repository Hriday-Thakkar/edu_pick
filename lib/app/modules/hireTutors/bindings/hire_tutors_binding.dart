import 'package:get/get.dart';

import '../controllers/hire_tutors_controller.dart';

class HireTutorsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HireTutorsController>(
      () => HireTutorsController(),
    );
  }
}
