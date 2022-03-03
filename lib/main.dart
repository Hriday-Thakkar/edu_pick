import 'package:edu_pick/app/modules/auth/views/auth_view.dart';
import 'package:edu_pick/app/modules/home/views/home.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'app/controllers/global_controller.dart';
import 'app/modules/auth/bindings/auth_binding.dart';
import 'app/routes/app_pages.dart';
import 'services/auth_services.dart';

void main() async {
  // No Error
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Get.put(GlobalController());
  var homeScreen;
  if (AuthService().isLoggedIn()) {
    print('Here');
    homeScreen = HomeView();
  } else {
    AuthBinding().dependencies();
    homeScreen = AuthView();
  }
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Application",
      home: homeScreen,
      // initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
