import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shiprider/PRS/View/PRS.dart';
import 'package:shiprider/Verify_LR/View/Verify_LR.dart';
import '../../Util/Export.dart';

class Home extends StatelessWidget {
  final controller = Get.put(HomeController());

  final PageStorageBucket bucket = PageStorageBucket();
  Widget currrentScreen = MyAccount();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: ColorsName.statusbarcolor,
                systemStatusBarContrastEnforced: true,
                statusBarIconBrightness: Brightness.light,
                statusBarBrightness: Brightness.light),
            automaticallyImplyLeading: false,
            toolbarHeight: 60,
            elevation: 0,
            titleSpacing: 6,
            iconTheme: IconThemeData(
              color: ColorsName.appcolor1, //change your color here
            ),
            title: Image.asset("assets/image/ship-rider-logo.png", width: 200),
            actions: <Widget>[
              Visibility(
                visible: controller.profileshow == "true",
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () async {
                        controller.profileshow = "false";
                        controller.update();
                        currrentScreen = MyAccount();
                      },
                      child: Container(
                        height: 40,
                        width: 38,
                        margin: EdgeInsets.only(
                            left: 0, right: 8, top: 12, bottom: 0),
                        decoration: BoxDecoration(
                            color: ColorsName.white,
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(
                                color: ColorsName.appcolor1, width: 1)),
                        child: Center(
                          child: CircleAvatar(
                            backgroundColor: ColorsName.white,
                            radius: 50.0, // Set the radius of the circle
                            backgroundImage: AssetImage(
                                "assets/image/q.png"), /* NetworkImage(
                                  'https://www.example.com/your-image-url.jpg')*/
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            centerTitle: true,
          ),
          body: PageStorage(bucket: bucket, child: currrentScreen),
          floatingActionButton: FloatingActionButton(
            child: Icon(
              Icons.qr_code_2,
              size: 40,
              color: ColorsName.textcolor,
            ),
            backgroundColor: Colors.white,
            onPressed: () {
              Get.offAll(() => QrView(), arguments: [
                {"from": ""}
              ]);
            },
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(),
            child: BottomAppBar(
              shape: CircularNotchedRectangle(),
              notchMargin: 8,
              child: Container(
                height: 55,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Visibility(
                              visible: controller.usertype=="",
                              child: MaterialButton(
                                minWidth: 40,
                                onPressed: () {
                                  currrentScreen = MyAccount();
                                  //currrentScreen = POD();
                                  controller.currentTab = 0;
                                  controller.profileshow = "false";
                                  controller.update();
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      LineAwesomeIcons.user,
                                      size: 20,
                                      color: controller.currentTab == 0
                                          ? Theme.of(Get.context!).brightness ==
                                          Brightness.light
                                          ? ColorsName.appcolor1
                                          : ColorsName.appcolor
                                          : Theme.of(Get.context!).brightness ==
                                          Brightness.light
                                          ? ColorsName.textcolor
                                          : ColorsName.white,
                                    ),
                                    Text(
                                      "Profile",
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: controller.currentTab == 0
                                              ? Theme.of(Get.context!).brightness ==
                                              Brightness.light
                                              ? ColorsName.appcolor1
                                              : ColorsName.appcolor
                                              : Theme.of(Get.context!).brightness ==
                                              Brightness.light
                                              ? ColorsName.textcolor
                                              : ColorsName.white,
                                          fontWeight: FontWeight.bold),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            MaterialButton(
                              minWidth: 40,
                              onPressed: () {
                                Get.offAll(() => QrView(), arguments: [
                                  {"from": "call"}
                                ]);
                                //currrentScreen = POD();
                                controller.currentTab = 1;
                                controller.profileshow = "true";
                                controller.update();
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    LineAwesomeIcons.phone_solid,
                                    size: 20,
                                    color: controller.currentTab == 1
                                        ? Theme.of(Get.context!).brightness ==
                                        Brightness.light
                                        ? ColorsName.appcolor1
                                        : ColorsName.appcolor
                                        : Theme.of(Get.context!).brightness ==
                                        Brightness.light
                                        ? ColorsName.textcolor
                                        : ColorsName.white,
                                  ),
                                  Text(
                                    "Call",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: controller.currentTab == 1
                                            ? Theme.of(Get.context!).brightness ==
                                            Brightness.light
                                            ? ColorsName.appcolor1
                                            : ColorsName.appcolor
                                            : Theme.of(Get.context!).brightness ==
                                            Brightness.light
                                            ? ColorsName.textcolor
                                            : ColorsName.white,
                                        fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                            ),
                          ],
                        )),
                    Container(
                      width: 80,
                    ),
                    Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            MaterialButton(
                              minWidth: 40,
                              onPressed: () {
                                currrentScreen = VerifyLR();
                                controller.currentTab = 2;
                                controller.profileshow = "true";
                                controller.update();
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    LineAwesomeIcons.file_alt,
                                    size: 20,
                                    color: controller.currentTab == 2
                                        ? Theme.of(Get.context!)
                                        .brightness ==
                                        Brightness.light
                                        ? ColorsName.appcolor1
                                        : ColorsName.appcolor
                                        : Theme.of(Get.context!)
                                        .brightness ==
                                        Brightness.light
                                        ? ColorsName.textcolor
                                        : ColorsName.white,
                                  ),
                                  Text(
                                    "Verify LR",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: controller.currentTab == 2
                                            ? Theme.of(Get.context!)
                                            .brightness ==
                                            Brightness.light
                                            ? ColorsName.appcolor1
                                            : ColorsName.appcolor
                                            : Theme.of(Get.context!)
                                            .brightness ==
                                            Brightness.light
                                            ? ColorsName.textcolor
                                            : ColorsName.white,
                                        fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                            ),
                            Visibility(
                              visible: controller.usertype=="",
                              child: MaterialButton(
                                minWidth: 40,
                                onPressed: () {
                                  currrentScreen = PRS();
                                  controller.currentTab = 3;
                                  controller.profileshow = "true";
                                  controller.update();
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      LineAwesomeIcons.file_image,
                                      size: 20,
                                      color: controller.currentTab == 3
                                          ? Theme.of(Get.context!)
                                          .brightness ==
                                          Brightness.light
                                          ? ColorsName.appcolor1
                                          : ColorsName.appcolor
                                          : Theme.of(Get.context!)
                                          .brightness ==
                                          Brightness.light
                                          ? ColorsName.textcolor
                                          : ColorsName.white,
                                    ),
                                    Text(
                                      "PRS",
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: controller.currentTab == 3
                                              ? Theme.of(Get.context!)
                                              .brightness ==
                                              Brightness.light
                                              ? ColorsName.appcolor1
                                              : ColorsName.appcolor
                                              : Theme.of(Get.context!)
                                              .brightness ==
                                              Brightness.light
                                              ? ColorsName.textcolor
                                              : ColorsName.white,
                                          fontWeight: FontWeight.bold),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )),
                    /* ,
                    */
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

/*  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: ColorsName.statusbarcolor,
                systemStatusBarContrastEnforced: true,
                statusBarIconBrightness: Brightness.light,
                statusBarBrightness: Brightness.light),
            automaticallyImplyLeading: false,
            shadowColor: Colors.white,
            toolbarHeight: 65,
            elevation: 1,
            titleSpacing: 6,
            iconTheme: IconThemeData(
              color: ColorsName.appcolor1, //change your color here
            ),

            title: Padding(
              padding: const EdgeInsets.only(top: 0, bottom: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 10),
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20)),
                          color: ColorsName.textcolor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10.0,right:10,top: 10,bottom: 10),
                          child: Image.asset("assets/image/finfect_logo.png"),
                        ),
                      ),
                      Image.asset(Utility.set_mainlogo(controller.pfu.toString().toLowerCase()),height: 45,width:120),
                    ],
                  ),
                  Image.asset(Utility.set_sublogo(controller.pfu.toString().toLowerCase()),height: 45,width:120),
                  Container(
                    margin: EdgeInsets.only(left: 10),
                    width: controller.pfu.toString().toLowerCase()=="d2f"?75:100,
                    child: Image.asset(Utility.set_sublogo(controller.pfu.toString().toLowerCase())),
                  )
                ],
              ),
            ),

            //centerTitle: true,
          ),
          body: GetBuilder<TabController>(
            init: TabController(),
            builder: (controller) {
              return controller.children[controller.currentIndex];
            },
          ),
          floatingActionButton: FloatingActionButton(child: Icon(Icons.qr_code_2),backgroundColor:Colors.white,onPressed: (){
           // Get.to(()=>Scanner());
          },),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

          bottomNavigationBar: Theme(

            data: Theme.of(context).copyWith(),
            child:GetBuilder<TabController>(
              builder: (controller) {
                return BottomNavigationBar(
                  onTap: controller.onTabTapped,
                  currentIndex: controller.currentIndex,
                  selectedItemColor: ColorsName.appcolor1,
                  unselectedItemColor: ColorsName.textcolor,


                  backgroundColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.white:ColorsName.bg_dark, // <-- This works for fixed
                  selectedItemColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.appcolor1:ColorsName.appcolor,
                  unselectedItemColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.textcolor:ColorsName.white,
                  type: BottomNavigationBarType.fixed,

                  //backgroundColor: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.white:ColorsName.bg_dark,
                  elevation: 20,
                  items: [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person_outline_sharp),
                      label: 'My Account',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.book_outlined),
                      label: 'TER',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.manage_search_sharp),
                      label: 'Track',
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }*/
}
