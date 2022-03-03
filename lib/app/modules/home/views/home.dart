import 'package:edu_pick/app/controllers/global_controller.dart';
import 'package:edu_pick/app/modules/home/controllers/home_controller.dart';
import 'package:edu_pick/app/modules/home/views/student/home_student_view.dart';
import 'package:edu_pick/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends GetView<HomeController> {
  HomeView({Key? key}) : super(key: key);
  final c = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.isLoading.value
        ? Scaffold(body: Center(child: CircularProgressIndicator()))
        : Get.find<GlobalController>().currentUser.value.role!.toLowerCase() ==
                'student'
            ? HomeStudentView()
            : Scaffold(
                body: Center(
                  child: InkWell(
                    onTap: () async {
                      await AuthService().logoutUser();
                    },
                    child: Text(
                      'Logout',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ));
  }
}
