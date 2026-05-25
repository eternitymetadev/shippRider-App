import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shiprider/Util/theme_controller.dart';
import '../../Util/Export.dart';

class MyAccount extends StatelessWidget {
  final ThemeController themeController = Get.find();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyAccountController>(
      init: MyAccountController(),
      builder: (controller) {
        return PopScope(
            canPop: false,
            onPopInvoked: (didPop) {
              if (didPop) {
                return;
              }
              onWillPop();
            },
            child: Scaffold(
              key: controller.scaffoldKey,
              body: GestureDetector(
                onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                child: SafeArea(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 30, bottom: 20),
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
                        customText(
                            text: controller.name.toString(),
                            color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                            size: 20,
                            fontWeight: FontWeight.w600),
                        /*controller.enabled
                            ? Shimmer.fromColors(
                            baseColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.cardshadowcolor_light:ColorsName.cardcolor_dark,
                            highlightColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.filledcolor:ColorsName.cardshadowcolor_dark,
                                child: Material_CustomButton(
                                    onTap: () {},
                                    buttonText:
                                        "                                ",
                                    bgcolor: Theme.of(context).brightness == Brightness.light ?ColorsName.cardcolor_light:ColorsName.cardcolor_dark,
                                    width: 0,
                                    height: 40,
                                    alignment: Alignment.center,
                                    radius: 20,
                                    paddingleft: 25,
                                    paddingright: 25,
                                    paddingtop: 1,
                                    paddingbottom: 1,
                                    fontcolor: Theme.of(context).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.white,
                                    fontsize: 16,
                                    fontweight: FontWeight.normal))
                            : Material_CustomButton(
                                onTap: () {},
                                buttonText: Utility.designation.toString(),
                            bgcolor: Theme.of(context).brightness == Brightness.light ?ColorsName.cardcolor_light:ColorsName.cardcolor_dark,
                                width: 0,
                                height: 40,
                                alignment: Alignment.center,
                                radius: 20,
                                paddingleft: 25,
                                paddingright: 25,
                                paddingtop: 1,
                                paddingbottom: 1,
                                fontcolor: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                                fontsize: 16,
                                fontweight: FontWeight.normal),*/
                        SizedBox(height: 30,),
                        Container(
                          child: Column(
                            children: [
                              controller.enabled
                                  ? Shimmer.fromColors(
                                baseColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.cardshadowcolor_light:ColorsName.cardcolor_dark,
                                highlightColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.filledcolor:ColorsName.cardshadowcolor_dark,
                                      child: Container(
                                        margin: EdgeInsets.only(
                                            top: 8, left: 8, right: 8),
                                        child: Card(
                                          surfaceTintColor: ColorsName.cardcolor_light,
                                          color: Theme.of(context).brightness == Brightness.light ?ColorsName.cardcolor_light:ColorsName.cardcolor_dark,
                                          shadowColor: ColorsName.cardshadowcolor_light,
                                          elevation: 1,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20.0),
                                            //set border radius more than 50% of height and width to make circle
                                          ),
                                          child: Container(
                                            height: 160,
                                          ),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      margin: EdgeInsets.only(
                                          top: 8, left: 8, right: 8),
                                      child: Card(
                                        surfaceTintColor: ColorsName.cardcolor_light,
                                        color: Theme.of(context).brightness == Brightness.light ?ColorsName.cardcolor_light:ColorsName.cardcolor_dark,
                                        shadowColor: ColorsName.cardshadowcolor_light,
                                        elevation: 10,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                          //set border radius more than 50% of height and width to make circle
                                        ),
                                        child: Column(
                                          children: [
                                            SizedBox(
                                              height: 12,
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                left: 12.0,
                                                right: 12,
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Expanded(
                                                      flex: 8,
                                                      child: Container(
                                                        child: Row(
                                                          children: [
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      top: 3,
                                                                      bottom: 3),
                                                              child: Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  customText(
                                                                      text:
                                                                          "Account Status",
                                                                      color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                                                                      size: 16,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600),
                                                                ],
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      )),
                                                  Expanded(
                                                    flex: 2,
                                                    child: Container(
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(50),
                                                          color: Utility
                                                              .status
                                                              .toString().toLowerCase()=="blocked"?ColorsName
                                                              .errorcolor:ColorsName
                                                              .suceescolor),
                                                      width: 40,
                                                      height: 30,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.all(
                                                                2.0),
                                                        child: customText(
                                                            text: "Active",
                                                            color:
                                                                ColorsName.white,
                                                            size: 14,
                                                            fontWeight:
                                                                FontWeight.w600),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 12.0, right: 12, top: 12),
                                              child: Container(
                                                color: ColorsName.hintcolor,
                                                width: Get.width,
                                                height: 1,
                                              ),
                                            ),
                                            SizedBox(
                                              height: 12,
                                            ),
                                            text_item("Name :",
                                                controller.name),
                                            text_item(
                                                "Mobile :",
                                                "+91 "+controller.phone),

                                            Visibility(
                                                visible: controller.licenseNumber.toString().isNotEmpty,
                                                child:
                                            text_item("Licence Number :",
                                                controller.licenseNumber)),
                                            SizedBox(
                                              height: 8,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                            ],
                          ),
                        ),
                        Container(
                          child: Column(
                            children: [
                              Container(
                                margin:
                                EdgeInsets.only(top: 20, left: 8, right: 8),
                                child: Card(
                                  surfaceTintColor: ColorsName.cardcolor_light,
                                  color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.cardcolor_light:ColorsName.cardcolor_dark,
                                  shadowColor: ColorsName.cardshadowcolor_light,
                                  elevation: 10,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(50.0),
                                    //set border radius more than 50% of height and width to make circle
                                  ),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 12.0,
                                          right: 12,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                                flex: 8,
                                                child: Container(
                                                  child: Row(
                                                    children: [
                                                      Padding(
                                                        padding:
                                                        const EdgeInsets.only(
                                                            top: 3,
                                                            bottom: 3),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                          children: [
                                                            customText(
                                                                text:
                                                                "Light Mode",
                                                                color:  Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                                                                size: 16,
                                                                fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                          ],
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                )),
                                            Expanded(
                                              flex: 2,
                                              child:
                                              Align(
                                                alignment: Alignment.centerRight,
                                                child: GestureDetector(
                                                  onTap: (){
                                                    themeController.toggleTheme();
                                                  },
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    width: 38,
                                                    height: 38,
                                                    decoration: BoxDecoration(
                                                      color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.cardshadowcolor_light:ColorsName.bg_dark,
                                                      shape: BoxShape.circle,
                                                    ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                      children: <Widget>[
                                                        Icon(Theme.of(Get.context!).brightness == Brightness.light ?Icons.light_mode_outlined:Icons.dark_mode_outlined,
                                                          color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor:ColorsName.white),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            Utility.LogOut(context);
                          },
                          child: Container(
                            width: Get.width,
                            margin: EdgeInsets.only(
                                top: 20, left: 8, right: 8, bottom: 40),
                            child: Card(
                              surfaceTintColor: ColorsName.logoutcolor_light,
                              color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.logoutcolor_light:ColorsName.logoutcolor_dark,
                              shadowColor: ColorsName.logoutcolor_light,
                              elevation: 10,
                              shape: RoundedRectangleBorder(
                                side: BorderSide(
                                  color: ColorsName.logouttextcolor,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(50.0),
                                //set border radius more than 50% of height and width to make circle
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 12.0,
                                      right: 12,
                                    ),
                                    child: customText(
                                        text: "Logout",
                                        color: ColorsName.logouttextcolor,
                                        size: 18,
                                        fontWeight: FontWeight.w700),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ));
      },
    );
  }

  //Text Item
  Widget text_item(
    String txt1,
    String txt2,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: 12.0, right: 12, top: 3, bottom: 3),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(
                        text: "$txt1",
                        color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                        size: 16,
                        fontWeight: FontWeight.w500),
                  ],
                ),
              )
            ],
          ),
        ),
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              customText(
                  text: "$txt2",
                  color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                  size: 16,
                  fontWeight: FontWeight.w500),
              SizedBox(
                width: 10,
              )
            ],
          ),
        ),
      ],
    );
  }

  //Back Press
  Future<bool> onWillPop() async {
    try {
      Utility.exit_app();
    } catch (e) {
      print(e);
    }
    return Future.value(false);
  }

}
