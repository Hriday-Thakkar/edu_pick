import 'package:edu_pick/app/modules/auth/controllers/auth_controller.dart';
import 'package:edu_pick/app/modules/auth/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpMain extends StatelessWidget {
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
                child: Image.asset(
                  'assets/images/EduPick_Logo.png',
                  height: 150,
                ),
              ),
              SizedBox(
                height: 1,
              ),
              Text(
                "Sign Up ",
                style: GoogleFonts.roboto()
                    .copyWith(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 5,
              ),

              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Full Name",
                          style: TextStyle(color: Colors.grey[600])),
                      TextFormField(
                        controller: controller.nameController,
                        decoration: InputDecoration(
                          hintText: "Full Name",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(
                        height: 25,
                      ),
                      Text("Phone Number",
                          style: TextStyle(color: Colors.grey[600])),
                      TextFormField(
                        controller: controller.phoneNumberController,
                        decoration: InputDecoration(
                          hintText: "Your Phone Number",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(
                        height: 25,
                      ),
                      Text("Email", style: TextStyle(color: Colors.grey[600])),
                      TextFormField(
                        controller: controller.signUpemailController,
                        decoration: InputDecoration(
                          hintText: "Your Email",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(
                        height: 25,
                      ),
                      Text(
                        "Password",
                        style: TextStyle(
                          color: Colors.grey[600],
                        ),
                      ),
                      TextFormField(
                        controller: controller.signUpPasswordController,
                        decoration: InputDecoration(
                          hintText: "Your Password",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: 25),
                      // GetBuilder<AuthController>(
                      //   builder: (_) => Switch.adaptive(
                      //     value: controller.isSwitchOn,
                      //     onChanged: (value) {
                      //       contchangeRole(value);
                      //     },
                      //   ),
                      // ),
                      Text(
                        "Role ",
                        style: TextStyle(
                          color: Colors.grey[600],
                        ),
                      ),
                      Obx(() => DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          items: controller.roleList
                              .map((String value) => DropdownMenuItem<String>(
                                  value: value, child: Text(value)))
                              .toList(),
                          onChanged: (value) {
                            controller.currentUserRole.value = value ?? '';
                          },
                          value: controller.currentUserRole.value)),
                      SizedBox(height: 25),
                      Center(
                        child: InkWell(
                          onTap: () async {
                            // print("login tapped");
                            await controller.createUser();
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
                                "Sign Up",
                                style: GoogleFonts.roboto().copyWith(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Center(
                        child: Text(
                          "Already have an account ?",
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
                            Get.to(LoginPage());
                          },
                          child: Text(
                            "Log in",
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
