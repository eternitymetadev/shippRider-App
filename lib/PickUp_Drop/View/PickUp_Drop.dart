import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:shiprider/Home/View/home.dart';
import 'package:shiprider/PickUp_Drop/Controller/PickUp_DropController.dart';
import 'package:shiprider/Verify_LR/Controller/Verify_LRController.dart';
import '../../Util/Color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Util/Export.dart';
import '../../Util/HelperWidgets.dart';

class PickUp_Drop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<PickupDropcontroller>(
      init: PickupDropcontroller(),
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
            resizeToAvoidBottomInset: false,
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
                      SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 5.0, bottom: 5, left: 5, right: 5),
                          child: Form(
                            key: controller.formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Card(
                                  surfaceTintColor: ColorsName.cardcolor_light,
                                  color: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? ColorsName.cardcolor_light
                                      : ColorsName.cardcolor_dark,
                                  shadowColor: ColorsName.cardshadowcolor_light,
                                  elevation: 10,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.0),
                                    //set border radius more than 50% of height and width to make circle
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(15.0),
                                    child: Column(
                                      children: [
                                        Stack(
                                          children: [
                                            Column(
                                              children: [
                                                customDropDown(
                                                    arrayList: controller
                                                        .Pickup_From_List,
                                                    dropDownVal: controller
                                                        .Pickup_From_Value,
                                                    labelText: "Pickup Branch",
                                                    onChanged: (String? data) {
                                                      controller
                                                              .Pickup_From_Value =
                                                          data!;
                                                      controller.update();
                                                      if (controller
                                                              .Pickup_From_Value !=
                                                          controller
                                                                  .Pickup_From_List[
                                                              0]) {
                                                        //controller.get_Consignor_Name(controller.Regional_ClientCode_List[controller.Regional_Client_List.indexOf(controller.reginalClient_Value)]);
                                                      }
                                                      controller.update();
                                                    },
                                                    validation: (value) {
                                                      if (controller
                                                              .Pickup_From_Value ==
                                                          controller
                                                                  .Pickup_From_List[
                                                              0]) {
                                                        return "Please Select Pickup Branch.";
                                                      } else {
                                                        return null;
                                                      }
                                                    }),
                                                SizedBox(
                                                  height: 15,
                                                ),
                                                customDropDown(
                                                    arrayList: controller
                                                        .Pickup_Drop_List,
                                                    dropDownVal: controller
                                                        .Pickup_Drop_Value,
                                                    labelText: "Pickup Drop Hub",
                                                    onChanged: (String? data) {
                                                      controller
                                                              .Pickup_Drop_Value =
                                                          data!;
                                                      controller.update();
                                                    },
                                                    validation: (value) {
                                                      if (controller
                                                              .Pickup_Drop_Value ==
                                                          controller
                                                                  .Pickup_Drop_List[
                                                              0]) {
                                                        return "Please Select Pickup Drop Hub.";
                                                      } else {
                                                        return null;
                                                      }
                                                    }),
                                              ],
                                            ),
                                            Align(
                                              alignment: Alignment.centerRight,
                                              child: Padding(
                                                padding: EdgeInsets.only(
                                                    top: 32, right: 0),
                                                child: MaterialButton(
                                                  onPressed: () {
                                                    if(controller.Pickup_Drop_Value!=controller.Pickup_Drop_List[0]&&
                                                    controller.Pickup_From_Value!=controller.Pickup_From_List[0]){
                                                      var temp="";
                                                      temp = controller.Pickup_From_Value;
                                                      controller.Pickup_From_Value = controller.Pickup_Drop_Value;
                                                      controller.Pickup_Drop_Value = temp;
                                                      controller.update();
                                                    }
                
                                                  },
                                                  color: ColorsName.appcolor,
                                                  textColor: Colors.white,
                                                  child: Icon(
                                                    Icons.swap_vert,
                                                    size: 25,
                                                  ),
                                                  padding: EdgeInsets.all(10),
                                                  shape: CircleBorder(),
                                                ),
                                              ),
                                            )
                                            /*Align(
                                              alignment: Alignment.centerRight,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(25),
                                                  color: Colors.white,
                                                ),
                                                child: Icon(
                                                  Icons.swap_vert_circle,
                                                  color: ColorsName.appcolor1,
                                                  size: 35,
                                                ),
                                                margin: EdgeInsets.only(
                                                    top: 35, right: 15),
                                                width: 35,
                                                height: 35,
                                              ),
                                            )*/
                                          ],
                                        ),
                                        SizedBox(
                                          height: 15,
                                        ),
                                        customTextfield_label(
                                            inputAction: TextInputAction.next,
                                            textController: controller
                                                .Invoice_numberController,
                                            focusNode:
                                                controller.Invoice_numberFocus,
                                            inputType: TextInputType.text,
                                            hint: "Invoice Number",
                                            labelText: "Invoice Number*",
                                            inputFormatter: [
                                              FilteringTextInputFormatter.allow(
                                                  RegExp(r'[ aA-zZ0-9-/]')),
                                            ],
                                            textCapitalization:
                                                TextCapitalization.words,
                                            max: 20,
                                            validation: (value) {
                                              if (controller
                                                      .Invoice_numberController
                                                      .text
                                                      .isEmpty &&
                                                  controller.LR_numberController
                                                      .text.isEmpty) {
                                                return "Please Enter Invoice Number";
                                              }
                                            }),
                                      ],
                                    ),
                                  ),
                                ),
                                Card(
                                  surfaceTintColor: ColorsName.cardcolor_light,
                                  color: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? ColorsName.cardcolor_light
                                      : ColorsName.cardcolor_dark,
                                  shadowColor: ColorsName.cardshadowcolor_light,
                                  elevation: 10,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.0),
                                    //set border radius more than 50% of height and width to make circle
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Form(
                                      key: controller.formKey1,
                                      child: Column(
                                        children: [
                                          Card(
                                            surfaceTintColor:
                                                ColorsName.cardcolor_light,
                                            color: Theme.of(context).brightness ==
                                                    Brightness.light
                                                ? ColorsName.cardcolor_light
                                                : ColorsName.cardcolor_dark,
                                            shadowColor:
                                                ColorsName.cardshadowcolor_light,
                                            elevation: 10,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                              //set border radius more than 50% of height and width to make circle
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(10.0),
                                              child: Column(
                                                children: [
                                                  customDropDown(
                                                      arrayList: controller
                                                          .Regional_Client_List,
                                                      dropDownVal: controller
                                                          .reginalClient_Value,
                                                      labelText: "Regional Client",
                                                      onChanged: (String? data) {
                                                        controller
                                                                .reginalClient_Value =
                                                            data!;
                                                        controller.update();
                                                        if (controller
                                                                .reginalClient_Value !=
                                                            controller
                                                                    .Regional_Client_List[
                                                                0]) {
                                                          /* controller.get_Consignor_Name(controller
                                                              .Regional_ClientCode_List[
                                                          controller.Regional_Client_List
                                                              .indexOf(controller
                                                              .reginalClient_Value)]);*/
                                                        }
                                                        controller.update();
                                                      },
                                                      validation: (value) {
                                                        if (controller
                                                                .LR_numberController
                                                                .text
                                                                .isEmpty &&
                                                            controller
                                                                    .reginalClient_Value ==
                                                                controller
                                                                        .Regional_Client_List[
                                                                    0]) {
                                                          return "Please Select Regional Client.";
                                                        } else {
                                                          return null;
                                                        }
                                                      }),
                                                  SizedBox(
                                                    height: 15,
                                                  ),
                                                  customDropDown(
                                                      arrayList: controller
                                                          .Consignor_Name_List,
                                                      dropDownVal: controller
                                                          .consignorName_Value,
                                                      labelText: "Consignor Name",
                                                      onChanged: (String? data) {
                                                        controller
                                                                .consignorName_Value =
                                                            data!;
                                                        controller.update();
                                                      },
                                                      validation: (value) {
                                                        if (controller
                                                                .LR_numberController
                                                                .text
                                                                .isEmpty &&
                                                            controller
                                                                    .consignorName_Value ==
                                                                controller
                                                                        .Consignor_Name_List[
                                                                    0]) {
                                                          return "Please Select Consignor Name.";
                                                        } else {
                                                          return null;
                                                        }
                                                      }),
                                                ],
                                              ),
                                            ),
                                          ),
                
                                          Card(
                                            surfaceTintColor:
                                            ColorsName.cardcolor_light,
                                            color: Theme.of(context).brightness ==
                                                Brightness.light
                                                ? ColorsName.cardcolor_light
                                                : ColorsName.cardcolor_dark,
                                            shadowColor:
                                            ColorsName.cardshadowcolor_light,
                                            elevation: 10,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                              BorderRadius.circular(20.0),
                                              //set border radius more than 50% of height and width to make circle
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                height: 380,
                                                child: ListView.builder(
                                                    shrinkWrap: true,
                                                    physics: AlwaysScrollableScrollPhysics(),
                                                    scrollDirection: Axis.vertical,
                                                    itemCount: 5,
                                                    itemBuilder:
                                                        (BuildContext context, int index) =>
                                                        Container(
                                                            width:
                                                            MediaQuery.of(context)
                                                                .size
                                                                .width,
                                                            padding:
                                                            EdgeInsets.symmetric(
                                                                horizontal: 0.0,
                                                                vertical: 0),
                                                            child: Card(
                                                              surfaceTintColor:
                                                              ColorsName.cardcolor_light,
                                                              color: Theme.of(context).brightness ==
                                                                  Brightness.light
                                                                  ? ColorsName.cardcolor_light
                                                                  : ColorsName.cardcolor_dark,
                                                              shadowColor:
                                                              ColorsName.cardshadowcolor_light,
                                                              elevation: 10,
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius:
                                                                BorderRadius.circular(20.0),
                                                                //set border radius more than 50% of height and width to make circle
                                                              ),
                                                              child:Padding(
                                                                padding: const EdgeInsets.all(8.0),
                                                                child: Column(
                                                                  children: [
                                                                    Align(
                                                                        alignment: Alignment.centerRight,
                                                                        child: Icon(CupertinoIcons.clear,size: 16,color: ColorsName.errorcolor,)),
                                                                    Row(
                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                      children: [
                                                                        customText(
                                                                            text:
                                                                            "Client : ",
                                                                            color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                                                                            size: 16,
                                                                            fontWeight:
                                                                            FontWeight
                                                                                .bold),
                                                                        Flexible(child:
                                                                        customText(
                                                                            text:
                                                                            "Adama India Private Limited - Ludhiana",
                                                                            color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                                                                            size: 16,
                                                                            fontWeight:
                                                                            FontWeight
                                                                                .normal)),
                                                                      ],
                                                                    ),
                                                                    Row(
                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                      children: [
                                                                        customText(
                                                                            text:
                                                                            "Consignor : ",
                                                                            color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                                                                            size: 16,
                                                                            fontWeight:
                                                                            FontWeight
                                                                                .bold),
                                                                        Flexible(child:
                                                                        customText(
                                                                            text:
                                                                            "Dhanuka Agricluture Private Limited.",
                                                                            color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                                                                            size: 16,
                                                                            fontWeight:
                                                                            FontWeight
                                                                                .normal)),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              )
                
                                                            ))),
                                              ),
                                            ),
                                          ),
                
                
                                          Card(
                                            surfaceTintColor:
                                                ColorsName.cardcolor_light,
                                            color: Theme.of(context).brightness ==
                                                    Brightness.light
                                                ? ColorsName.cardcolor_light
                                                : ColorsName.cardcolor_dark,
                                            shadowColor:
                                                ColorsName.cardshadowcolor_light,
                                            elevation: 10,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                              //set border radius more than 50% of height and width to make circle
                                            ),
                                            child: Container(
                                              alignment: Alignment.center,
                                              width: Get.width,
                                              height: 80,
                                              child: customText(
                                                  text: "- No Data Available -",
                                                  color: Theme.of(Get.context!)
                                                              .brightness ==
                                                          Brightness.light
                                                      ? ColorsName.textcolor1_light
                                                      : ColorsName.textcolor1_dark,
                                                  size: 16,
                                                  fontWeight: FontWeight.normal),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsets.fromLTRB(80, 10, 80, 0),
                                            child: Material_CustomButton_icon(
                                                onTap: () {
                                                  if (controller
                                                      .formKey1.currentState!
                                                      .validate()) {
                                                    FocusManager
                                                        .instance.primaryFocus
                                                        ?.unfocus();
                                                  }
                                                },
                                                buttonText: "Add",
                                                bgcolor: Theme.of(Get.context!)
                                                            .brightness ==
                                                        Brightness.light
                                                    ? ColorsName.appcolor
                                                    : ColorsName.white,
                                                width: 0,
                                                height: 42,
                                                alignment: Alignment.center,
                                                radius: 20,
                                                paddingleft: 0,
                                                paddingright: 0,
                                                paddingtop: 0,
                                                paddingbottom: 0,
                                                fontcolor: Theme.of(Get.context!)
                                                            .brightness ==
                                                        Brightness.light
                                                    ? ColorsName.white
                                                    : ColorsName.appcolor1,
                                                fontsize: 16,
                                                fontweight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Card(
                                  surfaceTintColor: ColorsName.cardcolor_light,
                                  color: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? ColorsName.cardcolor_light
                                      : ColorsName.cardcolor_dark,
                                  shadowColor: ColorsName.cardshadowcolor_light,
                                  elevation: 10,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.0),
                                    //set border radius more than 50% of height and width to make circle
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(15.0),
                                    child: Column(
                                      children: [
                                        Column(
                                          children: [
                                            customDropDown(
                                                arrayList:
                                                    controller.Vehicle_Type_List,
                                                dropDownVal: controller
                                                    .vehicleNumber_Value,
                                                labelText: "Vehicle Type",
                                                onChanged: (String? data) {
                                                  controller.vehicleNumber_Value =
                                                      data!;
                                                  controller.update();
                                                  if (controller
                                                          .vehicleNumber_Value !=
                                                      controller
                                                              .Vehicle_Type_List[
                                                          0]) {}
                                                  controller.update();
                                                },
                                                validation: (value) {
                                                  if (controller
                                                          .vehicleNumber_Value ==
                                                      controller
                                                          .Vehicle_Type_List[0]) {
                                                    return "Please Select Vehicle Type.";
                                                  } else {
                                                    return null;
                                                  }
                                                }),
                                            SizedBox(
                                              height: 15,
                                            ),
                                            customDropDown(
                                                arrayList: controller
                                                    .Vehicle_Number_List,
                                                dropDownVal: controller
                                                    .vehicleNumber_Value,
                                                labelText: "Vehicle Number",
                                                onChanged: (String? data) {
                                                  controller.vehicleNumber_Value =
                                                      data!;
                                                  controller.update();
                                                },
                                                validation: (value) {
                                                  if (controller
                                                          .vehicleNumber_Value ==
                                                      controller
                                                              .Vehicle_Number_List[
                                                          0]) {
                                                    return "Please Select Vehicle Number.";
                                                  } else {
                                                    return null;
                                                  }
                                                }),
                
                                            SizedBox(
                                              height: 15,
                                            ),
                                            customDropDown(
                                                arrayList: controller
                                                    .Driver_Name_List,
                                                dropDownVal: controller
                                                    .driverName_Value,
                                                labelText: "Driver Name",
                                                onChanged: (String? data) {
                                                  controller.driverName_Value =
                                                  data!;
                                                  controller.update();
                                                },
                                                validation: (value) {
                                                  if (controller
                                                      .driverName_Value ==
                                                      controller
                                                          .Driver_Name_List[
                                                      0]) {
                                                    return "Please Select Driver Name.";
                                                  } else {
                                                    return null;
                                                  }
                                                }),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.fromLTRB(30, 20, 30, 0),
                                  child: Material_CustomButton(
                                      onTap: () {
                                        if (controller.formKey.currentState!
                                            .validate()) {
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                        }
                                      },
                                      buttonText: "Submit",
                                      bgcolor:
                                          Theme.of(Get.context!).brightness ==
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
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Padding(
                                    padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
                                    child: Material_CustomButton(
                                        onTap: () async {
                                          onWillPop();
                                        },
                                        buttonText: "Discard & Back",
                                        bgcolor:
                                            Theme.of(Get.context!).brightness ==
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
                        color: ColorsName.appcolor1,
                        size: 16,
                        fontWeight: FontWeight.bold),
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
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: ColorsName.appcolor1),
                width: 110,
                height: 30,
                child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.calendar_month,size: 18,color: ColorsName.white,),
                        SizedBox(width: 2,),
                        customText(
                            text: txt2,
                            color:
                            ColorsName.white,
                            size: 15,
                            fontWeight:
                            FontWeight.w600),
                      ],
                    )),
              ),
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
