import 'package:flutter/material.dart';

import 'package:get/get.dart';

class HomePageTeacherView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('HomePageTeacherView'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'HomePageTeacherView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
