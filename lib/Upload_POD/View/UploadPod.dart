import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shiprider/Home/View/home.dart';
import 'package:shiprider/Util/HelperWidgets.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../Util/Export.dart';

class UploadPOD extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<UploadPODController>(
      init: UploadPODController(),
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
                                  text: "Upload POD",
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
                          padding: const EdgeInsets.only(left: 8.0, right: 8),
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
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      text_item("#" + controller.LR_Number,
                                          controller.lrdate),
                                      SizedBox(
                                        height: 5,
                                      ),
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
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Container(
                                        child: Card(
                                          color: Theme.of(Get.context!)
                                              .brightness ==
                                              Brightness.light
                                              ? ColorsName.cardcolor1_light
                                              : ColorsName.cardcolor1_dark,
                                          shadowColor:
                                          ColorsName.cardshadowcolor_light,
                                          elevation: 10,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(20.0),
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 13.0,
                                                    bottom: 13,
                                                    left: 12,
                                                    right: 12),
                                                child: Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                        flex: 5,
                                                        child: Container(
                                                          child: Row(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                            crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                            children: [
                                                              SvgPicture.asset(
                                                                "assets/image/package-delivered-stroke-rounded.svg",
                                                                color: ColorsName
                                                                    .appcolor,
                                                                semanticsLabel:
                                                                'My SVG Image',
                                                                height: 20,
                                                                width: 20,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .only(
                                                                    left:
                                                                    3),
                                                                child: customText(
                                                                    text: controller.quantity +
                                                                        " boxes",
                                                                    color: Theme.of(Get.context!).brightness ==
                                                                        Brightness
                                                                            .light
                                                                        ? ColorsName
                                                                        .linecolor_light
                                                                        : ColorsName
                                                                        .linecolor_dark,
                                                                    size: 16,
                                                                    fontWeight:
                                                                    FontWeight
                                                                        .w600),
                                                              )
                                                            ],
                                                          ),
                                                        )),
                                                    Expanded(
                                                        flex: 5,
                                                        child: Container(
                                                          child: Row(
                                                            mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                            crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                            children: [
                                                              SvgPicture.asset(
                                                                "assets/image/product-loading-stroke-rounded.svg",
                                                                color: ColorsName
                                                                    .appcolor,
                                                                semanticsLabel:
                                                                'My SVG Image',
                                                                height: 20,
                                                                width: 20,
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .only(
                                                                    left:
                                                                    3),
                                                                child: customText(
                                                                    text: controller.weight +
                                                                        " kg",
                                                                    color: Theme.of(Get.context!).brightness ==
                                                                        Brightness
                                                                            .light
                                                                        ? ColorsName
                                                                        .linecolor_light
                                                                        : ColorsName
                                                                        .linecolor_dark,
                                                                    size: 16,
                                                                    fontWeight:
                                                                    FontWeight
                                                                        .w600),
                                                              )
                                                            ],
                                                          ),
                                                        )),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                      margin:
                                      EdgeInsets.only(top: 10, bottom: 10),
                                      child: Stack(
                                        children: [
                                          Container(
                                            height: 100,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(20.0),
                                              color: Theme.of(Get.context!)
                                                  .brightness ==
                                                  Brightness.light
                                                  ? ColorsName.cardcolor1_light
                                                  : ColorsName.cardcolor1_dark,
                                            ),
                                            child: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 4.0),
                                                child: Align(
                                                  alignment:
                                                  Alignment.topCenter,
                                                  child: customText(
                                                      text: "Delivery Date",
                                                      color: Theme.of(Get
                                                          .context!)
                                                          .brightness ==
                                                          Brightness.light
                                                          ? ColorsName
                                                          .linecolor_light
                                                          : ColorsName
                                                          .linecolor_dark,
                                                      size: 15,
                                                      fontWeight:
                                                      FontWeight.w600),
                                                )),
                                          ),
                                          GestureDetector(
                                            onTap: () async {
                                              if(controller.verifyLrResponse!.data!.delivery_date.toString().isEmpty){
                                                controller.set_Delivery_Date(
                                                    "Delivery Date");
                                              }
                                            },
                                            child: Container(
                                                alignment: Alignment.center,
                                                margin:
                                                EdgeInsets.only(top: 25),
                                                height: 100,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius.circular(
                                                      20.0),
                                                  color: Theme.of(Get.context!)
                                                      .brightness ==
                                                      Brightness.light
                                                      ? ColorsName
                                                      .cardcolor_light
                                                      : ColorsName.bg_dark,
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                                  children: [
                                                    customText(
                                                        text: Utility.monthlist[controller.deliverymonth].toUpperCase(),
                                                        color: Theme.of(Get.context!)
                                                            .brightness ==
                                                            Brightness.light
                                                            ? ColorsName
                                                            .textcolor
                                                            : ColorsName
                                                            .textcolor1_dark,
                                                        size: 16,
                                                        fontWeight:
                                                        FontWeight.w200),
                                                    customText(
                                                        text:
                                                        controller.deliveryday.toString().length==1?"0${controller.deliveryday}":"${controller.deliveryday}",
                                                        color: Theme.of(Get
                                                            .context!)
                                                            .brightness ==
                                                            Brightness.light
                                                            ? ColorsName
                                                            .textcolor
                                                            : ColorsName
                                                            .textcolor1_dark,
                                                        size: 25,
                                                        fontWeight:
                                                        FontWeight.w200),
                                                    customText(
                                                        text:
                                                        "${controller.deliveryyear}",
                                                        color: Theme.of(Get
                                                            .context!)
                                                            .brightness ==
                                                            Brightness.light
                                                            ? ColorsName
                                                            .textcolor
                                                            : ColorsName
                                                            .textcolor1_dark,
                                                        size: 16,
                                                        fontWeight:
                                                        FontWeight.w200),
                                                    Padding(
                                                      padding:
                                                      const EdgeInsets.only(
                                                          left: 5.0,
                                                          right: 8,
                                                          bottom: 6),
                                                      child: Align(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        child: SvgPicture.asset(
                                                          "assets/image/pencil-edit-02-stroke-rounded.svg",
                                                          color: ColorsName
                                                              .appcolor,
                                                          semanticsLabel:
                                                          'My SVG Image',
                                                          height: 20,
                                                          width: 20,
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                )),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 7,
                                    child: Container(
                                      margin: EdgeInsets.only(
                                          top: 10, bottom: 10, left: 5),
                                      child: Stack(
                                        children: [
                                          Container(
                                            height: 100,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(20.0),
                                              color: Theme.of(Get.context!)
                                                  .brightness ==
                                                  Brightness.light
                                                  ? ColorsName.cardcolor1_light
                                                  : ColorsName.cardcolor1_dark,
                                            ),
                                            child: Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 4.0),
                                                child: Align(
                                                  alignment:
                                                  Alignment.topCenter,
                                                  child: customText(
                                                      text: "Upload POD",
                                                      color: Theme.of(Get
                                                          .context!)
                                                          .brightness ==
                                                          Brightness.light
                                                          ? ColorsName
                                                          .linecolor_light
                                                          : ColorsName
                                                          .linecolor_dark,
                                                      size: 15,
                                                      fontWeight:
                                                      FontWeight.w600),
                                                )),
                                          ),
                                          GestureDetector(
                                            onTap: () async {
                                              controller.showPictureSheet(
                                                  Get.context!);
                                            },
                                            child: Container(
                                                alignment: Alignment.center,
                                                margin:
                                                EdgeInsets.only(top: 25),
                                                height: 100,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius.circular(
                                                      20.0),
                                                  color: Theme.of(Get.context!)
                                                      .brightness ==
                                                      Brightness.light
                                                      ? ColorsName
                                                      .cardcolor_light
                                                      : ColorsName.bg_dark,
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                                  children: [
                                                    if (controller.isLoading)
                                                      Padding(
                                                        padding:
                                                        const EdgeInsets
                                                            .only(
                                                            bottom: 8.0),
                                                        child: SizedBox(
                                                            height: 20,
                                                            width: 20,
                                                            child:
                                                            CircularProgressIndicator(
                                                              color: ColorsName
                                                                  .appcolor1,
                                                            )),
                                                      )
                                                    else
                                                      SvgPicture.asset(
                                                        "assets/image/inbox-upload-stroke-rounded.svg",
                                                        color: ColorsName
                                                            .linecolor_light,
                                                        semanticsLabel:
                                                        'My SVG Image',
                                                        height: 50,
                                                        width: 50,
                                                      ),
                                                    Align(
                                                      alignment:
                                                      Alignment.topCenter,
                                                      child: customText(
                                                          text: controller
                                                              .DocName,
                                                          color: Theme.of(Get
                                                              .context!)
                                                              .brightness ==
                                                              Brightness
                                                                  .light
                                                              ? ColorsName
                                                              .linecolor_light
                                                              : ColorsName
                                                              .linecolor_dark,
                                                          size: 14,
                                                          fontWeight:
                                                          FontWeight.w500),
                                                    )
                                                  ],
                                                )),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 15,
                              ),
                              customText(
                                  text: "Remarks",
                                  color: Theme.of(Get.context!).brightness ==
                                      Brightness.light
                                      ? ColorsName.linecolor_light
                                      : ColorsName.linecolor_dark,
                                  size: 16,
                                  fontWeight: FontWeight.w600),
                              customTextfield_label(
                                  inputAction: TextInputAction.next,
                                  textController: controller.remarksController,
                                  focusNode: controller.remarksFocus,
                                  inputType: TextInputType.text,
                                  hint: "Enter Remarks here",
                                  labelText: "",
                                  inputFormatter: [
                                    /* FilteringTextInputFormatter.allow(
                                        RegExp(r'[ aA-zZ0-9]')),*/
                                    UpperCaseTextFormatter_firstcharacter(),
                                    FilteringTextInputFormatter.deny('  '),
                                    LengthLimitingTextInputFormatter(200)
                                  ],
                                  textCapitalization: TextCapitalization.words,
                                  max: 200,
                                  maxLine: 3,
                                  validation: (value) {
                                    /* if (controller
                                        .remarksController.text.isEmpty) {
                                      return "Please Enter Remarks.";
                                    }*/
                                    return null;

                                  }),
                              SizedBox(
                                height: 15,
                              ),
                              Material_CustomButton(
                                  onTap: () async {
                                    if (controller.formKey.currentState!
                                        .validate()) {
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();
                                      if (controller.DocName ==
                                          "Upload/Choose POD") {
                                        Utility.error_dialog(
                                            "Please Upload POD Photos.");
                                      } else {
                                        controller.Upload_POD();
                                      }
                                    }
                                  },
                                  buttonText: "Submit",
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
                              SizedBox(
                                height: 8,
                              ),
                              Material_CustomButton(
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
                                  fontweight: FontWeight.w500),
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
                      color:
                      Theme.of(Get.context!).brightness == Brightness.light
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
                  SizedBox(
                    width: 2,
                  ),
                  customText(
                      text: "$txt2",
                      color:
                      Theme.of(Get.context!).brightness == Brightness.light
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
