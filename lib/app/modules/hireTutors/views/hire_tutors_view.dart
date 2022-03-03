import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/hire_tutors_controller.dart';

class HireTutorsView extends GetView<HireTutorsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('HireTutorsView'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'HireTutorsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
