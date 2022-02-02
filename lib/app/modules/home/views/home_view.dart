import 'package:edu_pick/app/controllers/global_controller.dart';
import 'package:edu_pick/services/auth_services.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  final c = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xff12CDD4),
          // backgroundColor: Colors.red,
          elevation: 0,
          title: Text('HomeView'),
          centerTitle: true,
          leading: Container(),
        ),
        body: Center(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: 400,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: Color(0xff12CDD4),
                        borderRadius: BorderRadius.only(
                          // topRight: Radius.circular(40),

                          bottomLeft: Radius.circular(50),
                          bottomRight: Radius.circular(50),
                        ),
                        boxShadow: [
                          BoxShadow(color: Colors.black, spreadRadius: 2),
                        ]
                        // border: Border(
                        //   bottom: BorderSide(width: 16.0, color: Colors.black),
                        // ),
                        // color: Colors.red,
                        ),
                  ),
                  Center(
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/images/EduPick_Logo.png",
                          height: 100,
                        ),
                        SizedBox(
                          height: 25,
                        ),
                        Text(
                          "Welcome, ${Get.find<GlobalController>().currentUser.value.name}",
                          style: GoogleFonts.openSans().copyWith(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Balance :",
                          style: GoogleFonts.openSans().copyWith(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "\$19.00",
                          style: GoogleFonts.openSans().copyWith(
                            fontSize: 30,
                            decoration: TextDecoration.underline,
                            // fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Your Teachers:",
                          style: GoogleFonts.openSans().copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[700]),
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.arrow_back_ios_new,
                              size: 30,
                            ),
                            Container(
                              height: 70,
                              width: 300,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: Colors.black,
                                  width: 3,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 8.0, right: 8.0),
                                    child: Text(
                                      "Teacher",
                                      style: GoogleFonts.openSans().copyWith(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  Container(width: 40, color: Colors.white),
                                  Text(
                                    "|",
                                    style: GoogleFonts.openSans().copyWith(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Container(width: 40, color: Colors.white),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 8.0, right: 8.0),
                                    child: Text(
                                      "Subject",
                                      style: GoogleFonts.openSans().copyWith(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 30,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Text("haiudshf")
                ],
              )

              // Obx(() => Text(
              //     'Hello ${Get.find<GlobalController>().currentUser.value.name}')),
              // InkWell(
              //   onTap: () async {
              //     await AuthService().logoutUser();
              //   },
              //   child: Text(
              //     'Logout',
              //     style: TextStyle(fontSize: 20),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
