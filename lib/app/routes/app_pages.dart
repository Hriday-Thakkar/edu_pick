import 'package:get/get.dart';

import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/auth_view.dart';
import '../modules/hireTutors/bindings/hire_tutors_binding.dart';
import '../modules/hireTutors/views/hire_tutors_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home.dart';
import '../modules/planner/bindings/planner_binding.dart';
import '../modules/planner/views/planner_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.AUTH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.AUTH,
      page: () => AuthView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.PLANNER,
      page: () => PlannerView(),
      binding: PlannerBinding(),
    ),
    GetPage(
      name: _Paths.HIRE_TUTORS,
      page: () => HireTutorsView(),
      binding: HireTutorsBinding(),
    ),
  ];
}
