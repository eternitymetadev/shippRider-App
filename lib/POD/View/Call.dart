import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shiprider/Home/View/home.dart';
import 'package:shiprider/Util/HelperWidgets.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../Util/Export.dart';

class Call extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CallController>(
      init: CallController(),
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
              title:
              Image.asset("assets/image/ship-rider-logo.png", width: 200),
              centerTitle: true,
            ),
            body: GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0, top: 0),
                        child: Container(
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  onWillPop();
                                },
                                child: Icon(
                                  Icons.arrow_back_ios,
                                  size: 22,
                                  color: Theme.of(Get.context!).brightness ==
                                      Brightness.light
                                      ? ColorsName.appcolor1
                                      : ColorsName.white,
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: customText(
                                    text: "Contact Details",
                                    color: Theme.of(Get.context!).brightness ==
                                        Brightness.light
                                        ? ColorsName.appcolor1
                                        : ColorsName.white,
                                    size: 20,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SingleChildScrollView(
                        child: Form(
                          key: controller.formKey,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0,right: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                Card(
                                  color: Theme.of(Get.context!).brightness ==
                                      Brightness.light
                                      ? ColorsName.cardcolor_light
                                      : ColorsName.cardcolor_dark,
                                  shadowColor: ColorsName.cardshadowcolor_light,
                                  elevation: 10,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.0),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            customText(
                                                text: "",
                                                color: Theme.of(Get.context!).brightness ==
                                                    Brightness.light
                                                    ? ColorsName.linecolor_light
                                                    : ColorsName.linecolor_dark,
                                                size: 16,
                                                fontWeight: FontWeight.w500),
                                            Icon(
                                              Icons
                                                  .phone_android,
                                              color: ColorsName.appcolor,
                                              size: 20,
                                            ),
                                            SizedBox(width: 5,),
                                            GestureDetector(
                                              onTap: () {
                                                _makePhoneCall(controller.is_sale_return=="1"?controller.consignorContact:controller.consigneeContact);
                                              },
                                              child:  customText(
                                                  text: controller.is_sale_return=="1"?controller.consignorContact:controller.consigneeContact,
                                                  color: Theme.of(Get.context!).brightness ==
                                                      Brightness.light
                                                      ? ColorsName.appcolor1
                                                      : ColorsName.appcolor,
                                                  size: 18,
                                                  fontWeight: FontWeight.w600),
                                            )
                
                
                                          ],
                                        ),
                                        SizedBox(height: 10,),
                                        text_item("#"+controller.LR_Number, controller.lrdate),
                                        SizedBox(height: 5,),
                                        controller.is_sale_return ==
                                            "1"
                                            ? Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                          children: [
                                            Row(
                                              crossAxisAlignment:
                                              CrossAxisAlignment
                                                  .center,
                                              mainAxisAlignment:
                                              MainAxisAlignment
                                                  .start,
                                              children: [
                                                SvgPicture.asset(
                                                  "assets/image/location-check-01-stroke-rounded.svg",
                                                  color: ColorsName
                                                      .appcolor,
                                                  semanticsLabel:
                                                  'My SVG Image',
                                                  height: 20,
                                                  width: 20,
                                                ),
                                                SizedBox(width: 4),
                                                Flexible(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .start,
                                                    children: [
                                                      customText(
                                                          text: controller
                                                              .consigneeName,
                                                          color: Theme.of(Get.context!)
                                                              .brightness ==
                                                              Brightness
                                                                  .light
                                                              ? ColorsName
                                                              .textcolor1_light
                                                              : ColorsName
                                                              .textcolor1_dark,
                                                          size: 16,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold),
                                                      customText(
                                                          text: controller
                                                              .consigneeAddress,
                                                          color: Theme.of(Get.context!)
                                                              .brightness ==
                                                              Brightness
                                                                  .light
                                                              ? ColorsName
                                                              .linecolor_light
                                                              : ColorsName
                                                              .linecolor_dark,
                                                          size: 16,
                                                          fontWeight:
                                                          FontWeight
                                                              .w500),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                            Padding(
                                              padding:
                                              const EdgeInsets
                                                  .only(
                                                  top: 2.0,
                                                  bottom: 8,
                                                  left: 8),
                                              child: Container(
                                                height: 25,
                                                width: 1,
                                                color: Theme.of(Get
                                                    .context!)
                                                    .brightness ==
                                                    Brightness
                                                        .light
                                                    ? ColorsName
                                                    .linecolor_light
                                                    : ColorsName
                                                    .linecolor_dark,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                SvgPicture.asset(
                                                  "assets/image/pin-location-03-stroke-rounded.svg",
                                                  color: Colors.green,
                                                  semanticsLabel:
                                                  'My SVG Image',
                                                  height: 20,
                                                  width: 20,
                                                ),
                                                SizedBox(width: 4),
                                                Flexible(
                                                  child: customText(
                                                      text: controller.consignorName,
                                                      color: Theme.of(Get.context!)
                                                          .brightness ==
                                                          Brightness
                                                              .light
                                                          ? ColorsName
                                                          .textcolor1_light
                                                          : ColorsName
                                                          .textcolor1_dark,
                                                      size: 16,
                                                      fontWeight:
                                                      FontWeight
                                                          .bold),
                                                )
                                              ],
                                            ),
                                          ],
                                        )
                                            : Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                          children: [
                                            Row(
                                              children: [
                                                SvgPicture.asset(
                                                  "assets/image/pin-location-03-stroke-rounded.svg",
                                                  color: Colors.green,
                                                  semanticsLabel:
                                                  'My SVG Image',
                                                  height: 20,
                                                  width: 20,
                                                ),
                                                SizedBox(width: 4),
                                                Flexible(
                                                  child: customText(
                                                      text: controller.consignorName,
                                                      color: Theme.of(Get.context!)
                                                          .brightness ==
                                                          Brightness
                                                              .light
                                                          ? ColorsName
                                                          .textcolor1_light
                                                          : ColorsName
                                                          .textcolor1_dark,
                                                      size: 16,
                                                      fontWeight:
                                                      FontWeight
                                                          .bold),
                                                )
                                              ],
                                            ),
                                            Padding(
                                              padding:
                                              const EdgeInsets
                                                  .only(
                                                  top: 8.0,
                                                  bottom: 8,
                                                  left: 8),
                                              child: Container(
                                                height: 25,
                                                width: 1,
                                                color: Theme.of(Get
                                                    .context!)
                                                    .brightness ==
                                                    Brightness
                                                        .light
                                                    ? ColorsName
                                                    .linecolor_light
                                                    : ColorsName
                                                    .linecolor_dark,
                                              ),
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                              CrossAxisAlignment
                                                  .start,
                                              mainAxisAlignment:
                                              MainAxisAlignment
                                                  .start,
                                              children: [
                                                SvgPicture.asset(
                                                  "assets/image/location-check-01-stroke-rounded.svg",
                                                  color: ColorsName
                                                      .appcolor,
                                                  semanticsLabel:
                                                  'My SVG Image',
                                                  height: 20,
                                                  width: 20,
                                                ),
                                                SizedBox(width: 4),
                                                Flexible(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .start,
                                                    children: [
                                                      customText(
                                                          text: controller
                                                              .consigneeName,
                                                          color: Theme.of(Get.context!)
                                                              .brightness ==
                                                              Brightness
                                                                  .light
                                                              ? ColorsName
                                                              .textcolor1_light
                                                              : ColorsName
                                                              .textcolor1_dark,
                                                          size: 16,
                                                          fontWeight:
                                                          FontWeight
                                                              .bold),
                                                      customText(
                                                          text: controller
                                                              .consigneeAddress,
                                                          color: Theme.of(Get.context!)
                                                              .brightness ==
                                                              Brightness
                                                                  .light
                                                              ? ColorsName
                                                              .linecolor_light
                                                              : ColorsName
                                                              .linecolor_dark,
                                                          size: 16,
                                                          fontWeight:
                                                          FontWeight
                                                              .w500),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                       /* Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  SvgPicture.asset(
                                                    "assets/image/pin-location-03-stroke-rounded.svg",
                                                    color: Colors.green,
                                                    semanticsLabel: 'My SVG Image',
                                                    height: 20,
                                                    width: 20,
                                                  ),
                
                                                  Padding(
                                                    padding: const EdgeInsets.only(top: 8.0,bottom: 8),
                                                    child: Container(
                                                      height: 23,
                                                      width: 1,
                                                      color: Theme.of(Get.context!).brightness ==
                                                          Brightness.light
                                                          ? ColorsName.linecolor_light
                                                          : ColorsName.linecolor_dark,
                                                    ),
                                                  ),
                                                  SvgPicture.asset(
                                                    "assets/image/location-check-01-stroke-rounded.svg",
                                                    color: ColorsName.appcolor,
                                                    semanticsLabel: 'My SVG Image',
                                                    height: 20,
                                                    width: 20,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                                flex: 9,
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                
                                                    customText(
                                                        text:
                                                        controller.consignorName,
                                                        color: Theme.of(Get.context!).brightness ==
                                                            Brightness.light
                                                            ? ColorsName.textcolor1_light
                                                            : ColorsName.textcolor1_dark,
                                                        size: 16,
                                                        fontWeight: FontWeight.bold),
                                                    *//*customText(
                                                        text: controller.consignorAddress,
                                                        color: Theme.of(Get.context!).brightness ==
                                                            Brightness.light
                                                            ? ColorsName.linecolor_light
                                                            : ColorsName.linecolor_dark,
                                                        size: 16,
                                                        fontWeight: FontWeight.w500),*//*
                                                    SizedBox(height: 40,),
                                                    customText(
                                                        text: controller.consigneeName,
                                                        color: Theme.of(Get.context!).brightness ==
                                                            Brightness.light
                                                            ? ColorsName.textcolor1_light
                                                            : ColorsName.textcolor1_dark,
                                                        size: 16,
                                                        fontWeight: FontWeight.bold),
                                                    customText(
                                                        text: controller.consigneeAddress,
                                                        color: Theme.of(Get.context!).brightness ==
                                                            Brightness.light
                                                            ? ColorsName.linecolor_light
                                                            : ColorsName.linecolor_dark,
                                                        size: 16,
                                                        fontWeight: FontWeight.w500),
                
                
                
                                                  ],
                                                )
                
                
                                            ),
                                          ],
                                        ),*/
                                        SizedBox(height: 10,),
                
                
                
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:
                                  EdgeInsets.fromLTRB(
                                      30, 40, 30, 0),
                                  child: GestureDetector(
                                    onTap: (){
                                      _makePhoneCall(controller.is_sale_return=="1"?controller.consignorContact:controller.consigneeContact);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color:Theme.of(Get.context!).brightness ==
                                              Brightness.light
                                              ? ColorsName.appcolor
                                              : ColorsName.white,
                                        borderRadius: BorderRadius.all(Radius.circular(50))),
                                        child: Padding(
                                              padding: const EdgeInsets.only(top: 8.0,bottom: 8),
                                              child: Icon(Icons.add_call,color: ColorsName.white,),
                                            ),),
                                  ),
                                ),
                
                               /* Padding(
                                  padding:
                                  EdgeInsets.fromLTRB(
                                      30, 40, 30, 0),
                                  child:
                                  Material_CustomButton(
                                      onTap: () {
                                       _makePhoneCall(controller.is_sale_return=="1"?controller.consignorContact:controller.consigneeContact);
                
                                      },
                                      buttonText:
                                      "Call Now",
                                      bgcolor: Theme.of(Get.context!).brightness ==
                                          Brightness.light
                                          ? ColorsName.appcolor
                                          : ColorsName.white,
                                      width: 0,
                                      height: 45,
                                      alignment: Alignment.center,
                                      radius: 20,
                                      paddingleft: 0,
                                      paddingright: 0,
                                      paddingtop: 0,
                                      paddingbottom: 0,
                                      fontcolor:
                                      Theme.of(Get.context!).brightness ==
                                          Brightness.light
                                          ? ColorsName.white
                                          : ColorsName.appcolor1,
                                      fontsize: 16,
                                      fontweight: FontWeight.w500),
                                ),*/
                                SizedBox(
                                  height: 15,
                                ),
                
                
                                Padding(padding:  EdgeInsets.fromLTRB(30, 0, 30, 0),
                                    child:Material_CustomButton(
                                        onTap: () async {
                                          onWillPop();
                                        },
                                        buttonText: "Discard & Back",
                                        bgcolor: Theme.of(Get.context!).brightness ==
                                            Brightness.light
                                            ? ColorsName.cardshadowcolor_light
                                            : ColorsName.cardshadowcolor_dark,
                                        width: 0,
                                        height: 45,
                                        alignment: Alignment.center,
                                        radius: 20,
                                        paddingleft: 0,
                                        paddingright: 0,
                                        paddingtop: 0,
                                        paddingbottom: 0,
                                        fontcolor:
                                        Theme.of(Get.context!).brightness ==
                                            Brightness.light
                                            ? ColorsName.appcolor1
                                            : ColorsName.white,
                                        fontsize: 16,
                                        fontweight: FontWeight.w500)),
                
                                SizedBox(
                                  height: 20,
                                ),
                
                
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  //Text item
  Widget text_item(
      String txt1,
      String txt2,
      ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
            flex: 5,
            child: Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  customText(
                      text: "$txt1",
                      color: Theme.of(Get.context!).brightness ==
                          Brightness.light
                          ? ColorsName.textcolor
                          : ColorsName.white,
                      size: 16,
                      fontWeight: FontWeight.bold),

                  SvgPicture.asset(
                    "assets/image/award-05-stroke-rounded.svg",
                    color: Colors.green,
                    semanticsLabel: 'My SVG Image',
                    height: 22,
                    width: 22,
                  ),
                ],
              ),
            )),
        Expanded(
            flex: 5,
            child: Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    "assets/image/calendar-03-stroke-rounded.svg",
                    color: ColorsName.linecolor_light,
                    semanticsLabel: 'My SVG Image',
                    height: 20,
                    width: 20,
                  ),
                  SizedBox(width: 2,),
                  customText(
                      text: "$txt2",
                      color: Theme.of(Get.context!).brightness ==
                          Brightness.light
                          ? ColorsName.linecolor_light
                          : ColorsName.linecolor_dark,
                      size: 16,
                      fontWeight: FontWeight.w600),
                ],
              ),
            )),
      ],
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  //Back Press
  Future<bool> onWillPop() async {
    try {
      Get.offAll(() => Home(), arguments: [
        {"profileshow": "false"}
      ]);
      //Utility.exit_app();
    } catch (e) {
      print(e);
    }
    return Future.value(false);
  }
}
