import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:shiprider/PRS/View/PRS.dart';
import 'package:shiprider/PickUp_Drop/View/PickUp_Drop.dart';
import 'package:shiprider/Util/HelperWidgets.dart';
import '../../Home/View/home.dart';
import '../../Util/Export.dart';


class Login extends StatelessWidget {
  final controller = Get.put(LoginController());
  GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = new GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      init: LoginController(),
      builder: (controller) {
        return PopScope(
            canPop: false,
            onPopInvoked: (didPop) {
              try {
                 Utility.exit_app();
              } catch (e) {
                print(e);
              }
            },
            child: Scaffold(
              key: scaffoldKey,
              body: GestureDetector(
                onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                child: SafeArea(
                  child: Container(
                      height: Get.height,
                      width: Get.width,
                      alignment: Alignment.center,
                      child: SingleChildScrollView(
                          controller:controller.scrollController,
                          child: ConstrainedBox(
                        constraints: BoxConstraints(
                            maxHeight: MediaQuery.of(context).size.height),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: <Widget>[
                                  Expanded(
                                      flex: 5,
                                      child: Container(
                                        //color: ColorsName.white,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [

                                            Center(
                                              child: Image(
                                                width: 180,
                                                height: 160,
                                                fit: BoxFit.fill,
                                                image: AssetImage(
                                                    'assets/image/applogo.png'),
                                              ),
                                            ),
                                           SizedBox(height: 20,),
                                           // customText(text: "Welcome To ShipRider",color: ColorsName.appcolor,size: 28,fontWeight: FontWeight.bold),
                                           /* DefaultTextStyle(
                                              style: const TextStyle(
                                                fontSize: 28.0,
                                                  color: ColorsName.appcolor,fontWeight: FontWeight.bold
                                              ),
                                              child: AnimatedTextKit(
                                                animatedTexts: [
                                                  WavyAnimatedText('Welcome To ShipRider'),
                                                ],
                                                isRepeatingAnimation: true,
                                                totalRepeatCount: 10,
                                                onTap: () {
                                                  print("Tap Event");
                                                },
                                              ),
                                            )
                  */

                                          ],
                                        ),


                                      )),
                                  Expanded(
                                      flex: 6,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.only(topLeft: Radius.circular(50),topRight: Radius.circular(50)),
                                            color: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.white:ColorsName.cardcolor_dark,
                                            boxShadow: [
                                              BoxShadow(
                                                  spreadRadius: 30,
                                                  blurRadius: 20,
                                                  offset: Offset(0, 10),
                                                  color: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.cardshadowcolor_light:ColorsName.cardshadowcolor_dark
                                              )
                                            ]
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 20.0,right: 20),
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: <Widget>[
                                              Form(
                                                key: formKey,
                                                child: Column(
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                                  children: [
                                                    Container(
                                                      alignment: Alignment.bottomLeft,
                                                      margin: EdgeInsets.fromLTRB(
                                                          0, 15, 0, 10),
                                                      child: Text(
                                                        "Login",
                                                        style: TextStyle(
                                                            fontWeight: FontWeight.bold,
                                                            color: ColorsName.appcolor1,
                                                            fontSize: 25),
                                                      ),
                                                    ),
                                                    customText(text: "Enter your registered mobile number",color: ColorsName.textcolor1_light,size: 18,fontWeight: FontWeight.w500),
                                                    SizedBox(
                                                      height: 40,
                                                    ),
                                                    customTextfield_errorcolor(
                                                      hint:
                                                      "xxxxx xxxxx",
                                                      textController: controller
                                                          .mobileController,
                                                      readonly: false,
                                                      isfilled: true,
                                                      textCapitalization:
                                                      TextCapitalization
                                                          .words,
                                                      prefixIcon: Icon(Icons.call,color: ColorsName.iconcolor,),
                                                      focusNode:
                                                      controller.mobileFocus,
                                                      inputType:
                                                      TextInputType.number,
                                                      fillColor:  Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.filledcolor:ColorsName.cardshadowcolor_dark,
                                                      inputAction:
                                                      TextInputAction.next,
                                                      textAlign: TextAlign.left,
                                                      inputFormatter: [
                                                        NoLeadingSpaceFormatter(),
                                                        FilteringTextInputFormatter.allow(
                                                            RegExp("[6-9][0-9]*")),
                                                        FilteringTextInputFormatter.deny('  '),
                                                        LengthLimitingTextInputFormatter(
                                                            10)
                                                      ],
                                                      validation: (value) {
                                                        if (value!.isEmpty) {
                                                          return "Enter Mobile Number.";
                                                        } else if (value.length < 10) {
                                                          return "Mobile number is invalid.";
                                                        } else if (value
                                                            .substring(0, 1)
                                                            .trim() !=
                                                            "6" &&
                                                            value
                                                                .substring(0, 1)
                                                                .trim() !=
                                                                "7" &&
                                                            value.substring(0, 1).trim() !=
                                                                "8" &&
                                                            value.substring(0, 1).trim() !=
                                                                "9") {
                                                          return "Mobile number is invalid.";
                                                        } else if (!Utility.validateData(
                                                            "Mobile", value)) {
                                                          return "Mobile number is invalid.";
                                                        }
                                                        return null;
                                                      },
                                                    ),

                                                //  Text(controller.a.toString()),

                                                  //Login
                                                    Padding(
                                                      padding:
                                                      EdgeInsets.fromLTRB(
                                                          0, 40, 0, 0),
                                                      child:
                                                      Material_CustomButton(
                                                          onTap: () {
                                                            //Get.to(() => PickUp_Drop());

                                                            if (formKey
                                                                .currentState!
                                                                .validate()) {
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();

                                                              /*Get.off(()=>UploadPOD(), arguments: [
                                                                {"Qr_Data": ""}
                                                              ]);*/
                                                              controller.Login();

                                                            }
                                                          },
                                                          buttonText:
                                                          "GET OTP",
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
                                                    ),





                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ))),
                ),
              ),
            ));
      },
    );
  }



}
