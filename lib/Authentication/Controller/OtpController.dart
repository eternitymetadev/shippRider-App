import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Home/View/home.dart';
import '../../Util/Export.dart';

class OtpController extends GetxController {
  late Dio dio;
  late ApiServices apiServices;
  var data = Get.arguments;
  var mobilenumber="",
   otp = "";

  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    //showPictureDialog(Get.context!);
    dio = new Dio();
    apiServices = ApiServices(dio);
    mobilenumber = data[0]['mobilenumber'];
    update();
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
  }

  //Verify OTP
  Future<VerifyOtpResponse?> Verify_OTP() async {
    VerifyOtpResponse? verifyOtpResponse;
    var bool = await Utility.checkConnection(Get.context!);
    if (bool) {
      Utility.bkdisable =
          Utility.progressDialog(Get.context!, true, "Please Wait...");
    var encoder = new JsonEncoder.withIndent("     ");
    //log("VerifyOTP_req  " + mobileController.text.toString().trim());
    verifyOtpResponse = await apiServices.VerifyOTP_Service(
        mobilenumber,otp);
    log("VerifyOTP_req  " + mobilenumber+" "+otp);
      log("VerifyOTP_res  " + encoder.convert(verifyOtpResponse));

      if (verifyOtpResponse.status.toString().toLowerCase() == "success") {
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
        Utility.success_dialog("Welcome ${verifyOtpResponse.data!.user!.name}");
        Get.offAll(()=>Home(),arguments: [{"profileshow":"false"}]);
        Utility.addStringToSF("registered", "true");
        Utility.addStringToSF("token", verifyOtpResponse.data!.token.toString());
        Utility.addStringToSF("driverID", verifyOtpResponse.data!.user!.driverID.toString());
        Utility.addStringToSF("name", verifyOtpResponse.data!.user!.name.toString());
        Utility.addStringToSF("phone", verifyOtpResponse.data!.user!.phone.toString());
        Utility.addStringToSF("licenseNumber", verifyOtpResponse.data!.user!.licenseNumber.toString());
        Utility.addStringToSF("licenseImage", verifyOtpResponse.data!.user!.licenseImage.toString());
        Utility.addStringToSF("usertype", verifyOtpResponse.data!.user!.usertype.toString());
        Utility.addStringToSF("branchId", verifyOtpResponse.data!.user!.branchId.toString());
        update();
      } else {
        Utility.error_dialog("${verifyOtpResponse.message}");
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
      }
    }
    return verifyOtpResponse;
  }

}
