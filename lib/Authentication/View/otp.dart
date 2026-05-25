import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shiprider/Home/View/home.dart';
import 'package:shiprider/Util/HelperWidgets.dart';
import 'package:otp_pin_field/otp_pin_field.dart';
import '../../Util/Export.dart';


class OTP extends StatelessWidget {
  final controller = Get.put(OtpController());
  GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();
  final _otpPinFieldController = GlobalKey<OtpPinFieldState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OtpController>(
      init: OtpController(),
      builder: (controller) {
        return PopScope(
            canPop: false,
            onPopInvoked: (didPop) {
              try {
                Get.back();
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
                    //color: ColorsName.white,
                      height: Get.height,
                      width: Get.width,
                      alignment: Alignment.center,
                      child: SingleChildScrollView(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                                maxHeight: MediaQuery
                                    .of(context)
                                    .size
                                    .height),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment
                                        .stretch,
                                    children: <Widget>[
                                      Expanded(
                                          flex: 5,
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment
                                                .center,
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
                  
                                            ],
                                          )),
                                      Expanded(
                                        flex: 6,
                                        child:Container(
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
                                            padding: const EdgeInsets.only(
                                                left: 20.0, right: 20),
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              mainAxisAlignment:
                                              MainAxisAlignment.center,
                  
                                              children: <Widget>[
                                                Column(
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                                  children: [
                                                    Container(
                                                      alignment: Alignment
                                                          .bottomLeft,
                                                      margin: EdgeInsets.fromLTRB(
                                                          0, 15, 0, 10),
                                                      child: Text(
                                                        "Enter OTP",
                                                        style: Theme.of(Get.context!).brightness == Brightness.light?TextStyle(fontWeight: FontWeight.bold, color: ColorsName.appcolor1, fontSize: 25):TextStyle(fontWeight: FontWeight.bold, color: ColorsName.appcolor, fontSize: 25),
                                                      ),
                                                    ),
                                                    customText(
                                                        text: "Please enter the otp we've sent.",
                                                        color: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                                                        size: 18,
                                                        fontWeight: FontWeight
                                                            .w500),
                                                    SizedBox(
                                                      height: 40,
                                                    ),
                  
                                                    OtpPinField(
                                                      fieldWidth: 55,
                                                      fieldHeight: 50,
                                                      key: _otpPinFieldController,
                                                      autoFillEnable: false,
                                                      textInputAction: TextInputAction.done,
                                                      onSubmit: (text) {
                                                        print('Entered pin is $text');
                                                        controller.otp = text;
                                                      },
                                                      onChange: (text) {
                                                        print('Enter on change pin is $text');
                                                      },
                                                      onCodeChanged: (code) {
                                                        print('onCodeChanged  is $code');
                                                      },
                                                      otpPinFieldStyle: OtpPinFieldStyle(
                                                        textStyle: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_normal_textcolor:Utility.textstyle18_normal_white,
                                                        defaultFieldBorderColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.filledcolor:ColorsName.filledcolor,
                                                        activeFieldBorderColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.filledcolor:ColorsName.filledcolor,
                                                        defaultFieldBackgroundColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.filledcolor:ColorsName.cardshadowcolor_dark,
                                                        activeFieldBackgroundColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.filledcolor:ColorsName.cardshadowcolor_dark,
                                                        filledFieldBackgroundColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.filledcolor:ColorsName.cardshadowcolor_dark,
                                                        filledFieldBorderColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.filledcolor:ColorsName.filledcolor,fieldBorderRadius: 15,
                                                        fieldBorderWidth: 1,
                                                      ),
                                                      maxLength: 4,
                                                      showCursor: true,
                                                      cursorColor: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.textcolor:ColorsName.white,
                                                      //showCustomKeyboard: false,
                                                      //showDefaultKeyboard: true,
                                                      cursorWidth: 2,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      otpPinFieldDecoration: OtpPinFieldDecoration.custom,
                                                    ),
                  
                  
                                                    //Login
                                                    Padding(
                                                      padding:
                                                      EdgeInsets.fromLTRB(
                                                          0, 40, 0, 0),
                                                      child:
                                                      Material_CustomButton(
                                                          onTap: () {
                                                            if (controller.otp
                                                                .isEmpty) {
                                                              customToast(
                                                                msg: "Please enter OTP.",
                                                                position: ToastGravity
                                                                    .TOP,
                                                              );
                                                            } else {
                                                              //Get.offAll(()=>Home());
                                                              controller
                                                                  .Verify_OTP();
                                                            }
                                                          },
                                                          buttonText:
                                                          "VALIDATE OTP",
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
                                                    SizedBox(height: 10,),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .center,
                                                      children: [
                                                        customText(
                                                            text: "+91-${controller.mobilenumber}",
                                                            color: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.textcolor1_light:ColorsName.textcolor1_dark,
                                                            size: 17,
                                                            fontWeight: FontWeight
                                                                .w500),
                                                        GestureDetector(
                                                          onTap: () {
                                                            Get.back();
                                                          },
                                                          child: customText(
                                                              text: " Change",
                                                              color: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.appcolor1:ColorsName.appcolor,
                                                              size: 17,
                                                              fontWeight: FontWeight
                                                                  .w500),
                                                        )
                  
                  
                                                      ],)
                  
                  
                                                  ],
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
