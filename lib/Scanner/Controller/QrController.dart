import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:shiprider/POD/View/Call.dart';
import '../../Util/Export.dart';
import '../Model/Verify_LR_Response.dart';

class QrController extends GetxController {
  late Dio dio;
  late ApiServices apiServices;
  var from = "";
  var token = "";
  var driverID = "";
  late StateSetter _setState;
  Barcode? result;
  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  var data = Get.arguments;

  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  @override
  void reassemble() {
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    }
    controller!.resumeCamera();
  }

  void onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    update();
    controller.scannedDataStream.listen((scanData) {
      result = scanData;
      if (result!.code != null) {
        Verify_LR(result!.code.toString());
        controller.pauseCamera();
        update();
      }
      update();
    });
  }

  void onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    log('${DateTime.now().toIso8601String()}_onPermissionSet $p');
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please allow Permission')),
      );
    }
  }

  @override
  void onInit() {
    dio = new Dio();
    apiServices = ApiServices(dio);
    data = Get.arguments;
    from = data[0]["from"];
    getShared_Pref();
    super.onInit();
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  //Get SharedPrefences
  getShared_Pref() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString("token") ?? "";
    driverID = prefs.getString("driverID") ?? "";
    update();
  }

  //Verify LR
  Future<VerifyLrResponse?> Verify_LR(var Qr_Data) async {
    VerifyLrResponse? verifyLrResponse;
    var bool = await Utility.checkConnection(Get.context!);
    if (bool) {
      var parts = Qr_Data.split(',');
      var final_lr = parts[0]
          .substring(parts[0].indexOf("-") + 1, parts[0].length)
          .trim();
      Utility.bkdisable =
          Utility.progressDialog(Get.context!, true, "Please Wait...");
      var encoder = new JsonEncoder.withIndent("     ");
      log("VerifyLR_req  " + final_lr);
      log("VerifyLR_req  " + Qr_Data);
      try {
        //verifyLrResponse = await apiServices.Verify_LR('Bearer $token', "1373451", "");
        verifyLrResponse =
            await apiServices.Verify_LR('Bearer $token', final_lr, "");
        log("VerifyLR_res  " + encoder.convert(verifyLrResponse));
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
        if (verifyLrResponse!.statuscode == 200) {
          if (verifyLrResponse.status.toString().toLowerCase() == "success") {
            if (from == "") {
              Get.off(() => UploadPOD(), arguments: [
                {"LR_Number": final_lr},
                {"verifyLrResponse": verifyLrResponse}
              ]);
              Utility.success_dialog("${verifyLrResponse.message}");
            } else {
              Get.off(() => Call(), arguments: [
                {"LR_Number": final_lr},
                {"verifyLrResponse": verifyLrResponse}
              ]);
              Utility.success_dialog("${verifyLrResponse.message}");
            }
          }else if(verifyLrResponse.status.toString().toLowerCase() == "error"){
            Error_DialogBox(Get.context!, verifyLrResponse.message);
          }
          update();
        } else if (verifyLrResponse.statuscode == 401) {
          Utility.auto_Logout();
        }
      } catch (e) {
        print(e);
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
        if (e.toString().contains("401")) {
          Utility.auto_Logout();
        }
      }
    }
    return verifyLrResponse;
  }

  //Error_DialogBox Out
  Error_DialogBox(BuildContext context, var msg) {
    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text("Alert"),
      content: Text(msg),
      actions: <Widget>[
        /*new TextButton(
          onPressed: () {
            Get.back();
          },
          child: new Text('No'),
        ),*/
        new TextButton(
          onPressed: () {
            controller!.resumeCamera();
            Get.back();
          },
          child: new Text('OK'),
        ),
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(canPop: false, onPopInvoked: (didPop) {}, child: alert);
      },
    );
  }
}
