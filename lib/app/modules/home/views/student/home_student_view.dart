import 'package:edu_pick/app/controllers/global_controller.dart';
import 'package:edu_pick/app/modules/hireTutors/views/hire_tutors_view.dart';
import 'package:edu_pick/app/modules/planner/views/planner_view.dart';
import 'package:edu_pick/services/auth_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../controllers/home_controller.dart';

class HomeStudentView extends GetView<HomeController> {
  final c = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        key: key,
        appBar: AppBar(
          backgroundColor: Color(0xff1EC7E1),
          // backgroundColor: Colors.red,
          elevation: 0,
          // title: AssetImage('assets/images/dummyprofilepic.png'),
          // Column(
          //   children: [
          //     Text('Hi, Hriday', style: TextStyle(color: Colors.black)),
          //     Text('Today is 27-10', style: TextStyle(color: Colors.black)),
          //   ],
          // ),
          actions: [
            InkWell(
              child: CircleAvatar(
                backgroundImage:
                    AssetImage('assets/images/dummyprofilepic.png'),
              ),
            ),
            SizedBox(width: 30)
          ],
          centerTitle: true,
          // leading: Container(),
        ),
        drawer: Drawer(
          backgroundColor: Colors.black,
          child: Container(
            color: Color(0xff1EC7E1),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  padding: EdgeInsets.zero,
                  child: UserAccountsDrawerHeader(
                    decoration: BoxDecoration(color: Color(0xff1EC7E1)),
                    margin: EdgeInsets.zero,
                    accountName: Text(
                        "${Get.find<GlobalController>().currentUser.value.name}"),
                    accountEmail: Text(
                        "${Get.find<GlobalController>().currentUser.value.email}"),
                    currentAccountPicture: CircleAvatar(
                      backgroundImage: AssetImage(
                        'assets/images/dummyprofilepic.png',
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // Navigator.pushNamed(context, MyRoutes.homeRoute);
                    Get.to(HireTutorsView());
                  },
                  child: ListTile(
                      leading: Icon(
                        CupertinoIcons.plus_circle,
                        color: Colors.white,
                        size: 30,
                      ),
                      title: Text("Hire Tutors",
                          textScaleFactor: 1.5,
                          style: TextStyle(color: Colors.white))),
                ),
                // InkWell(
                //   onTap: () {
                //     Navigator.pushNamed(context, MyRoutes.chat);
                //   },
                //   child: ListTile(
                //       leading: Icon(CupertinoIcons.calendar_badge_plus,
                //           color: Colors.white),
                //       title: Text("Calendar",
                //           textScaleFactor: 1.5,
                //           style: TextStyle(color: Colors.white))),
                // ),
                InkWell(
                  onTap: () {
                    // Navigator.pushNamed(context, MyRoutes.cart);
                  },
                  child: ListTile(
                    leading: Icon(CupertinoIcons.cart, color: Colors.white),
                    title: Text(
                      "Cart",
                      textScaleFactor: 1.5,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // Navigator.pushNamed(context, MyRoutes.profile);
                  },
                  child: ListTile(
                      leading: Icon(CupertinoIcons.profile_circled,
                          color: Colors.white),
                      title: Text("My Profile",
                          textScaleFactor: 1.5,
                          style: TextStyle(color: Colors.white))),
                )
              ],
            ),
          ),
        ),
        body: ListView(
          children: [
            // SizedBox(height: 30),
            Container(
              height: 350,
              width: double.infinity,
              color: Color(0xff1EC7E1),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/EduPick_Logo.png',
                    height: 100,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Welcome ${Get.find<GlobalController>().currentUser.value.name}",
                    style: GoogleFonts.rubik().copyWith(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Balance:",
                    style: GoogleFonts.rubik().copyWith(
                      fontSize: 25,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "\$19.99",
                    style: GoogleFonts.rubik().copyWith(
                      fontSize: 25,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Your Selected tutors",
                    style: GoogleFonts.rubik().copyWith(
                      fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.arrow_back_ios_new),
                      SizedBox(width: 10),
                      Container(
                        height: 75,
                        width: 300,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(width: 2),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CircleAvatar(
                                backgroundImage: AssetImage(
                                    'assets/images/dummyprofilepic.png'),
                              ),
                            ),
                            SizedBox(width: 20),
                            // Text("|", style: TextStyle(fontSize: 55))
                            Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text("Teacher name"),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text("Computer Science"),
                                )
                              ],
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.cancel_presentation_outlined,
                                    color: Colors.red),
                                Text(
                                  "Cancel",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward_ios_outlined),
                    ],
                  )
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  color: Colors.transparent,
                  height: 40,
                  width: 100,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Get.to(PlannerView());
                      },
                      child: Container(
                        child: Center(
                          child: Text(
                            "Planner",
                            style: GoogleFonts.abel().copyWith(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        height: 150,
                        width: 150,
                      ),
                    ),
                    SizedBox(
                      width: 50,
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(HireTutorsView());
                      },
                      child: Container(
                        child: Center(
                          child: Text(
                            "Find Tutors",
                            style: GoogleFonts.abel().copyWith(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        height: 150,
                        width: 150,
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 30,
                  width: 100,
                  color: Colors.transparent,
                ),
                Container(
                  child: Center(
                    child: Text(
                      "Resources",
                      style: GoogleFonts.abel().copyWith(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  height: 120,
                  width: 250,
                ),
                InkWell(
                  onTap: () async {
                    await AuthService().logoutUser();
                  },
                  child: Text(
                    'Logout',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ],
            )
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          // backgroundColor: Color(0xff1EC7E1),
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home, size: 27),
                title: Text(
                  "Home",
                ),
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.chat_bubble,
                  size: 27,
                ),
                title: Text(
                  "Chat",
                  // style: TextStyle(
                  //   color: Colors.black,
                  // ),
                ),
                backgroundColor: Colors.blue),
            BottomNavigationBarItem(
                icon: Icon(Icons.person, size: 27),
                title: Text(
                  "Profile",
                ),
                backgroundColor: Colors.blue),
          ],
        ),
      ),
    );
  }
}


              // Container(
              //   height: 120,
              //   width : double.infinity,
              //   decoration: BoxDecoration(
              //       color: Color(0xff12CDD4),
              //       borderRadius: BorderRadius.circular(10)),
              //   child: Stack(
              //     children: [
              //       Positioned(
              //           top: 20,
              //           left: 20,
              //           child: SizedBox(
              //             width: Get.width * 0.4,
              //             child: Text(
              //                 'Hi, Hriday, acajkaskx  baksjxjk asxasx asjx asxasjxnjasxjasnn asjnx',
              //                 maxLines: 2,
              //                 style: TextStyle(color: Colors.white)),
              //           )),
              //       Positioned(top: 70, child: Text('Today is 27-10')),
              //       Positioned(
              //         right: -25,
              //         top: -30,
              //         child: Container(
              //           width: 140,
              //           height: 140,
              //           decoration: BoxDecoration(
              //             shape: BoxShape.circle,
              //             color: Colors.white.withOpacity(0.3),
              //           ),
              //         ),
              //       ),
              //       Positioned(
              //         right: -21,
              //         top: -30,
              //         child: Container(
              //           width: 120,
              //           height: 120,
              //           decoration: BoxDecoration(
              //             shape: BoxShape.circle,
              //             color: Colors.white.withOpacity(0.5),
              //           ),
              //         ),
              //       ),
              //       Positioned(
              //         right: -15,
              //         top: -30,
              //         child: Container(
              //           width: 100,
              //           height: 100,
              //           decoration: BoxDecoration(
              //             shape: BoxShape.circle,
              //             color: Colors.white.withOpacity(0.3),
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),




          // body: Center(
          //   child: Column(
          //     children: [
          //       Stack(
          //         children: [
          //           Container(
          //             height: 400,
          //             width: double.infinity,
          //             decoration: BoxDecoration(
          //                 color: Color(0xff12CDD4),
          //                 borderRadius: BorderRadius.only(
          //                   // topRight: Radius.circular(40),
          //                   bottomLeft: Radius.circular(50),
          //                   bottomRight: Radius.circular(50),
          //                 ),
          //                 boxShadow: [
          //                   BoxShadow(color: Colors.black, spreadRadius: 2),
          //                 ]
          //                 // border: Border(
          //                 //   bottom: BorderSide(width: 16.0, color: Colors.black),
          //                 // ),
          //                 // color: Colors.red,
          //                 ),
          //           ),
          //           Center(
          //             child: Column(
          //               children: [
          //                 Image.asset(
          //                   "assets/images/EduPick_Logo.png",
          //                   height: 100,
          //                 ),
          //                 SizedBox(
          //                   height: 25,
          //                 ),
          //                 Text(
          //                   "Welcome, ${Get.find<GlobalController>().currentUser.value.name}",
          //                   style: GoogleFonts.openSans().copyWith(
          //                     fontSize: 30,
          //                     fontWeight: FontWeight.bold,
          //                     color: Colors.white,
          //                   ),
          //                 ),
          //                 SizedBox(height: 20),
          //                 Text(
          //                   "Balance :",
          //                   style: GoogleFonts.openSans().copyWith(
          //                     fontSize: 25,
          //                     fontWeight: FontWeight.bold,
          //                     color: Colors.white,
          //                   ),
          //                 ),
          //                 Text(
          //                   "\$19.00",
          //                   style: GoogleFonts.openSans().copyWith(
          //                     fontSize: 30,
          //                     decoration: TextDecoration.underline,
          //                     // fontWeight: FontWeight.bold,
          //                     color: Colors.white,
          //                   ),
          //                 ),
          //                 SizedBox(height: 20),
          //                 Text(
          //                   "Your Teachers:",
          //                   style: GoogleFonts.openSans().copyWith(
          //                       fontSize: 15,
          //                       fontWeight: FontWeight.bold,
          //                       color: Colors.grey[700]),
          //                 ),
          //                 SizedBox(height: 5),
          //                 Row(
          //                   mainAxisAlignment: MainAxisAlignment.center,
          //                   children: [
          //                     Icon(
          //                       Icons.arrow_back_ios_new,
          //                       size: 30,
          //                     ),
          //                     Container(
          //                       height: 70,
          //                       width: 300,
          //                       decoration: BoxDecoration(
          //                         color: Colors.white,
          //                         border: Border.all(
          //                           color: Colors.black,
          //                           width: 3,
          //                         ),
          //                       ),
          //                       child: Row(
          //                         children: [
          //                           Padding(
          //                             padding: const EdgeInsets.only(
          //                                 left: 8.0, right: 8.0),
          //                             child: Text(
          //                               "Teacher",
          //                               style: GoogleFonts.openSans().copyWith(
          //                                 fontSize: 20,
          //                                 fontWeight: FontWeight.bold,
          //                                 color: Colors.black,
          //                               ),
          //                             ),
          //                           ),
          //                           Container(width: 40, color: Colors.white),
          //                           Text(
          //                             "|",
          //                             style: GoogleFonts.openSans().copyWith(
          //                               fontSize: 30,
          //                               fontWeight: FontWeight.bold,
          //                               color: Colors.black,
          //                             ),
          //                           ),
          //                           Container(width: 40, color: Colors.white),
          //                           Padding(
          //                             padding: const EdgeInsets.only(
          //                                 left: 8.0, right: 8.0),
          //                             child: Text(
          //                               "Subject",
          //                               style: GoogleFonts.openSans().copyWith(
          //                                 fontSize: 20,
          //                                 fontWeight: FontWeight.bold,
          //                                 color: Colors.black,
          //                               ),
          //                             ),
          //                           ),
          //                         ],
          //                       ),
          //                     ),
          //                     Icon(
          //                       Icons.arrow_forward_ios,
          //                       size: 30,
          //                     ),
          //                   ],
          //                 ),
          //               ],
          //             ),
          //           ),
          //           // Text("haiudshf")
          //         ],
          //       )

          //       // Obx(() => Text(
          //       //     'Hello ${Get.find<GlobalController>().currentUser.value.name}')),
          //       // InkWell(
          //       //   onTap: () async {
          //       //     await AuthService().logoutUser();
          //       //   },
          //       //   child: Text(
          //       //     'Logout',
          //       //     style: TextStyle(fontSize: 20),
          //       //   ),
          //       // ),
          //     ],
          //   ),
          // ),