import 'package:edu_pick/app/modules/auth/views/login_view.dart';
import 'package:edu_pick/app/modules/auth/views/signupMain_view.dart';
import 'package:edu_pick/services/auth_services.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/auth_controller.dart';

class AuthView extends GetView<AuthController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('AuthView'),
      //   centerTitle: true,
      // ),
      // body: Column(
      //   children: [
      //     Text(
      //       'AuthView is working',
      //       style: TextStyle(fontSize: 20),
      //     ),
      //     SizedBox(
      //       height: 30,
      //     ),
      //     TextButton(
      //       child: Text("Register"),
      //       onPressed: () async {
      //         await controller.createUser();
      //       },
      //     ),
      //     TextButton(
      //       child: Text("Login"),
      //       onPressed: () async {
      // await controller.loginUser();
      //       },
      //     ),
      //     TextButton(
      //       child: Text("Forgot Password?"),
      //       onPressed: () async {
      //         await AuthService()
      //             .handleForgotPassword('hriday.thakkar@gmail.com');
      //       },
      //     )
      //   ],
      // ),
      body: Container(
        color: Colors.white,
        height: double.infinity,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(top: 0.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50.0),
                child:
                    Image.asset('assets/images/EduPick_Logo.png', height: 160),
              ),
              SizedBox(
                height: 5,
              ),
              Text(
                "Welcome to EduPick",
                style: GoogleFonts.roboto()
                    .copyWith(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 60,
              ),
              InkWell(
                onTap: () {
                  Get.to(LoginPage());
                },
                child: Container(
                  height: 50,
                  width: 280,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      "Login",
                      style: GoogleFonts.roboto().copyWith(
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 50,
              ),
              InkWell(
                onTap: () {
                  Get.to(SignUpMain());
                },
                child: Container(
                  height: 50,
                  width: 280,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.blue),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      "Sign Up",
                      style: GoogleFonts.roboto().copyWith(
                        fontSize: 20,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 70),
              ClipRRect(
                borderRadius: BorderRadius.circular(15.0),
                child: Image.asset(
                  "assets/images/welcome_image_auth.png",
                  height: 250,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
