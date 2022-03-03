import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/planner_controller.dart';

class PlannerView extends GetView<PlannerController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PlannerView'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'PlannerView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
