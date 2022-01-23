import 'package:edu_pick/services/auth_services.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/auth_controller.dart';

class AuthView extends GetView<AuthController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AuthView'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Text(
            'AuthView is working',
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(
            height: 30,
          ),
          TextButton(
            child: Text("Register"),
            onPressed: () async {
              await controller.createUser();
            },
          ),
          TextButton(
            child: Text("Login"),
            onPressed: () async {
              await controller.loginUser();
            },
          ),
          TextButton(
            child: Text("Forgot Password?"),
            onPressed: () async {
              await AuthService()
                  .handleForgotPassword('hriday.thakkar@gmail.com');
            },
          )
        ],
      ),
    );
  }
}
