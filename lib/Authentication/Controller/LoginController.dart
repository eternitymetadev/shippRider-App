import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../ApiUtils/Apiservices.dart';
import '../../Util/Export.dart';
import '../Model/Login_Response.dart';
import '../View/otp.dart';

class LoginController extends GetxController {
  late Dio dio;
  late ApiServices apiServices;
  TextEditingController mobileController = new TextEditingController();
  FocusNode mobileFocus = FocusNode();
  final GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = new GlobalKey<FormState>();
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    //showPictureDialog(Get.context!);
    dio = new Dio();
    apiServices = ApiServices(dio);
    super.onInit();
  }

  @override
  void dispose() {
    scaffoldKey.currentState!.dispose();
    super.dispose();
  }

  void scrollToPosition() {
    scrollController.animateTo(
      300.0, // Offset to scroll to
      duration: Duration(seconds: 1), // Duration of the animation
      curve: Curves.easeInOut, // Curve for the animation
    );
  }

  //Login
  Future<LoginResponse?> Login() async {
    LoginResponse? loginResponse;
    var bool = await Utility.checkConnection(Get.context!);
    if (bool) {
      Utility.bkdisable =
          Utility.progressDialog(Get.context!, true, "Please Wait...");
    var encoder = new JsonEncoder.withIndent("     ");
    log("Login_req  " + mobileController.text.toString().trim());
      loginResponse = await apiServices.Login_Service(
          mobileController.text.toString().trim());
      log("Login_res  " + encoder.convert(loginResponse));

      if (loginResponse.status.toString().toLowerCase() == "success") {
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
        Utility.success_dialog("Otp sent to +91${mobileController.text.toString().trim()}");
        /*customToast(
          msg: "Otp sent to ${mobileController.text.toString().trim()}",
          position: ToastGravity.CENTER,
        );*/
        //Utility.showSuccessAlert(Get.context!,"Otp sent to ${mobileController.text.toString().trim()}")
        Get.to(() => OTP(), arguments: [
          {"mobilenumber":mobileController.text.toString().trim()},
        ]);
        update();
      } else {
        if(loginResponse.message.toString().toLowerCase().contains("blocked")){
          Utility.error_dialog("Your account is Inactive.Contact Your administrator.");
        }else{
          Utility.error_dialog("${loginResponse.message}");
        }
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
      }
    }
    return loginResponse;
  }
}
