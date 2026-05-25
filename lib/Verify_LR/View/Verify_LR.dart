import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:shiprider/Home/View/home.dart';
import 'package:shiprider/Verify_LR/Controller/Verify_LRController.dart';
import '../../Util/Color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Util/Export.dart';
import '../../Util/HelperWidgets.dart';

class VerifyLR extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<VerifyLRController>(
      init: VerifyLRController(),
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
            body: GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Form(
                            key: controller.formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SizedBox(
                                  height: 10,
                                ),
                                Visibility(
                                  visible: true,
                                  //controller.usertype.toString().toLowerCase()!="user",
                                  child: Column(
                                    children: [
                                      customTextfield_label(
                                          inputAction: TextInputAction.next,
                                          textController:
                                              controller.LR_numberController,
                                          focusNode: controller.LR_numberFocus,
                                          inputType: TextInputType.number,
                                          hint: "LR Number",
                                          labelText: "LR Number*",
                                          inputFormatter: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp(r'[0-9]')),
                                          ],
                                          textCapitalization:
                                              TextCapitalization.words,
                                          max: 10,
                                          validation: (value) {
                                            if (controller.LR_numberController
                                                    .text.isEmpty &&
                                                controller
                                                    .Invoice_numberController
                                                    .text
                                                    .isEmpty) {
                                              return "Please Enter LR Number";
                                            }
                                          }),
                                      SizedBox(
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
                                Visibility(
                                  visible: controller.branchId.isNotEmpty,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          color: ColorsName.textcolor,
                                          height: 1,
                                          width: 100,
                                        ),
                                      ),
                                      /* Padding(padding: EdgeInsets.only(left: 15,right: 15),
                                     child: customText(
                                         text: "Or",
                                         color: ColorsName.textcolor1_light,
                                         size: 18,
                                         fontWeight: FontWeight.bold),),*/
                                      Padding(
                                          padding:
                                              EdgeInsets.only(left: 10, right: 10),
                                          child: Container(
                                            width: 34,
                                            height: 34,
                                            child: Padding(
                                              padding: EdgeInsets.all(2),
                                              // border width
                                              child: Container(
                                                // or ClipRRect if you need to clip the content
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: ColorsName
                                                      .appcolor1, // inner circle color
                                                ),
                                                alignment: Alignment.center,
                                                child: customText(
                                                    text: "Or",
                                                    color:
                                                        ColorsName.textcolor1_dark,
                                                    size: 14,
                                                    fontWeight: FontWeight
                                                        .bold), // inner content
                                              ),
                                            ),
                                          )),
                                      Expanded(
                                        child: Container(
                                          color: ColorsName.textcolor,
                                          height: 1,
                                          width: 100,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Visibility(
                                  visible: controller.branchId.isNotEmpty,
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                      ),
                                      /* TypeAheadField(
                                    suggestionsCallback: controller.get_RegionalClient_Suggestions,
                                    // Get suggestions based on the query
                                    controller: controller.Regional_ClientController,
                                    builder: (context, textcontroller,
                                        focusNode) =>
                                        customTextfield_label(
                                            inputAction: TextInputAction
                                                .next,
                                            textController: textcontroller,
                                            focusNode: focusNode,
                                            readonly: false,
                                            hint: "Regional Client",
                                            textCapitalization: TextCapitalization
                                                .sentences,
                                            validation: (value) {
                                              if (controller.reginalClient_Value == controller.Regional_Client_List[0]) {
                                                return "Please Select Regional Client.";
                                              }else if (!controller.Regional_Client_List.contains(controller.reginalClient_Value)) {
                                                return "Please Select Regional Client.";
                                              } else {
                                                return null;
                                              }
                                            }
                                        ),
                                    itemBuilder: (context,
                                        suggestion) {
                                      return ListTile(
                                        title: Text(suggestion),
                                      );
                                    },
                                    onSelected: (String value) {
                                      controller.reginalClient_Value=value;
                                      controller.Regional_ClientController.text = value;
                                      controller.get_Consignor_Name(controller.Regional_ClientCode_List[controller.Regional_Client_List.indexOf(controller.reginalClient_Value)]);
                                      controller.update();
                                    },
                
                                  ),
                
                
                                  SizedBox(
                                    height: 15,
                                  ),
                
                                  TypeAheadField(
                                    suggestionsCallback: controller.get_Consignor_Suggestions,
                                    // Get suggestions based on the query
                                    controller: controller.Consignor_nameController,
                                    builder: (context, textcontroller,
                                        focusNode) =>
                                        customTextfield_label(
                                            inputAction: TextInputAction
                                                .next,
                                            textController: textcontroller,
                                            focusNode: focusNode,
                                            readonly: false,
                                            hint: "Consignor Name",
                                            textCapitalization: TextCapitalization
                                                .sentences,
                                            validation: (value) {
                                              if (controller.consignorName_Value ==
                                                  controller.Consignor_Name_List[0]) {
                                                return "Please Select Consignor Name.";
                                              }else if (!controller.Consignor_Name_List.contains(controller.consignorName_Value)) {
                                                return "Please Select valid Consignor Name.";
                                              } else {
                                                return null;
                                              }
                                            }
                                        ),
                                    itemBuilder: (context,
                                        suggestion) {
                                      return ListTile(
                                        title: Text(suggestion),
                                      );
                                    },
                                    onSelected: (String value) {
                                      controller.consignorName_Value=value;
                                      controller.Consignor_nameController.text = value;
                                      controller.update();
                                    },
                
                                  ),*/
                
                                      customDropDown(
                                          arrayList:
                                              controller.Regional_Client_List,
                                          dropDownVal:
                                              controller.reginalClient_Value,
                                          labelText: "Regional Client",
                                          onChanged: (String? data) {
                                            controller.reginalClient_Value =
                                                data!;
                                            controller.update();
                                            if (controller.reginalClient_Value !=
                                                controller
                                                    .Regional_Client_List[0]) {
                                              controller.get_Consignor_Name(controller
                                                      .Regional_ClientCode_List[
                                                  controller.Regional_Client_List
                                                      .indexOf(controller
                                                          .reginalClient_Value)]);
                                            }
                                            controller.update();
                                          },
                                          validation: (value) {
                                            if (controller.LR_numberController
                                                    .text.isEmpty &&
                                                controller.reginalClient_Value ==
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
                                          arrayList:
                                              controller.Consignor_Name_List,
                                          dropDownVal:
                                              controller.consignorName_Value,
                                          labelText: "Consignor Name",
                                          onChanged: (String? data) {
                                            controller.consignorName_Value =
                                                data!;
                                            controller.update();
                                          },
                                          validation: (value) {
                                            if (controller.LR_numberController
                                                    .text.isEmpty &&
                                                controller.consignorName_Value ==
                                                    controller
                                                        .Consignor_Name_List[0]) {
                                              return "Please Select Consignor Name.";
                                            } else {
                                              return null;
                                            }
                                          }),
                                      SizedBox(
                                        height: 15,
                                      ),
                                      customTextfield_label(
                                          inputAction: TextInputAction.next,
                                          textController:
                                              controller.Invoice_numberController,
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
                                Padding(
                                  padding: EdgeInsets.fromLTRB(30, 40, 30, 0),
                                  child: Material_CustomButton(
                                      onTap: () {
                                        if (controller.formKey.currentState!
                                            .validate()) {
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                          controller.Verify_LR();
                                        }
                                      },
                                      buttonText: "Verify",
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
