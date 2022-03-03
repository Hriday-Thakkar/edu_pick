import 'package:edu_pick/app/modules/auth/controllers/auth_controller.dart';
import 'package:edu_pick/app/modules/auth/views/signupMain_view.dart';
// import 'package:edu_pick/app/modules/auth/views/signup_tutor_view.dart';
import 'package:edu_pick/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class LoginPage extends StatelessWidget {
  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        height: double.infinity,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(top: 0.0),
          child: Column(
            children: [
              // SizedBox(
              //   height: 1,
              // ),
              Padding(
                padding: const EdgeInsets.only(right: 10.0, top: 30),
                child:
                    Image.asset('assets/images/EduPick_Logo.png', height: 202),
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "Log In",
                style: GoogleFonts.roboto()
                    .copyWith(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 40,
              ),

              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Email", style: TextStyle(color: Colors.grey[600])),
                      TextFormField(
                        controller: controller.emailController,
                        decoration: InputDecoration(
                          hintText: "Your Email",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(
                        height: 35,
                      ),
                      Text("Password",
                          style: TextStyle(color: Colors.grey[600])),
                      TextFormField(
                        controller: controller.passwordController,
                        decoration: InputDecoration(
                          hintText: "Your password",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          // await AuthService().handleForgotPassword("a");
                          Alert(
                            context: context,
                            title: "Forgot Password",
                            content: Column(
                              children: <Widget>[
                                TextField(
                                  controller: controller.forgotPassEmail,
                                  decoration: InputDecoration(
                                    icon: Icon(Icons.email_outlined),
                                    labelText: 'Email Id',
                                  ),
                                ),
                              ],
                            ),
                            buttons: [
                              DialogButton(
                                onPressed: () async {
                                  try {
                                    await AuthService().handleForgotPassword(
                                        controller.forgotPassEmail.text);
                                  } catch (e) {
                                    print(controller.forgotPassEmail.text);
                                  }
                                },
                                child: Text(
                                  "Send email",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 20),
                                ),
                              )
                            ],
                          ).show();
                        },
                        child: Text("Forgot Password?",
                            style: TextStyle(color: Colors.blue)),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Obx(() => InkWell(
                              onTap: controller.isLoggingIn.value
                                  ? null
                                  : () async {
                                      await controller.loginUser();
                                    },
                              child: Container(
                                height: 50,
                                width: 280,
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Center(
                                  child: controller.isLoggingIn.value
                                      ? CircularProgressIndicator(
                                          color: Colors.white)
                                      : Text(
                                          "Login",
                                          style: GoogleFonts.roboto().copyWith(
                                            fontSize: 20,
                                            color: Colors.white,
                                          ),
                                        ),
                                ),
                              ),
                            )),
                      ),
                      SizedBox(height: 45),
                      Center(
                        child: Text(
                          "Don't have an account ?",
                          style: TextStyle(
                              fontSize: 17,
                              fontStyle: FontStyle.italic,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            Get.to(SignUpMain());
                          },
                          child: Text(
                            "Sign up",
                            style: TextStyle(
                                fontSize: 19,
                                fontStyle: FontStyle.italic,
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
