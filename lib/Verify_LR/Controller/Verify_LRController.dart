import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart' as Dio;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:shiprider/Scanner/Model/Verify_LR_Response.dart';
import 'package:shiprider/Verify_LR/Model/Consignor_Name_Response.dart';
import 'package:shiprider/Verify_LR/Model/Regional_Client_Response.dart';
import '../../Util/Export.dart';

class VerifyLRController extends GetxController {
  late Dio.Dio dio;
  late ApiServices apiServices;
  final GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = new GlobalKey<FormState>();
  var token = "";
  var driverID = "";
  var usertype = "";
  var branchId = "";
  var reginalClient_Value = "Select Regional Client";
  var consignorName_Value = "Select Consignor Name";
  List<String> Regional_Client_List = ["Select Regional Client"];
  List<String> Regional_ClientCode_List = ["Select Regional Client"];
  List<String> Consignor_Name_List = ["Select Consignor Name"];
  List<String> Consignor_NameCode_List = ["Select Consignor Name"];

  TextEditingController LR_numberController = new TextEditingController();
  TextEditingController Regional_ClientController = new TextEditingController();
  TextEditingController Consignor_nameController = new TextEditingController();
  TextEditingController Invoice_numberController = new TextEditingController();
  FocusNode LR_numberFocus = new FocusNode();
  FocusNode Regional_ClientFocus = new FocusNode();
  FocusNode Consignor_nameFocus = new FocusNode();
  FocusNode Invoice_numberFocus = new FocusNode();

  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    dio = new Dio.Dio();
    apiServices = ApiServices(dio);
    getShared_Pref();
    super.onInit();
  }

  @override
  void dispose() {
    scaffoldKey.currentState!.dispose();
    super.dispose();
  }

  //Get SharedPrefences
  getShared_Pref() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    token = prefs.getString("token") ?? "";
    driverID = prefs.getString("driverID") ?? "";
    usertype = prefs.getString("usertype") ?? "";
    branchId = prefs.getString("branchId") ?? "";
    if (branchId.toString().isNotEmpty) {
      get_Regional_Client();
    }
    update();
  }

  //DropDown Suggestion
  List<String> get_RegionalClient_Suggestions(String query) {
    return Regional_Client_List.where(
        (fruit) => fruit.toLowerCase().contains(query.toLowerCase())).toList();
  }

  List<String> get_Consignor_Suggestions(String query) {
    return Consignor_Name_List.where(
        (fruit) => fruit.toLowerCase().contains(query.toLowerCase())).toList();
  }

  //Regional Client
  Future<RegionalClientResponse?> get_Regional_Client() async {
    RegionalClientResponse? regionalClientResponse;
    var bool = await Utility.checkConnection(Get.context!);
    if (bool) {
      try {
        regionalClientResponse =
            await apiServices.Regional_Client('Bearer $token');
        var encoder = new JsonEncoder.withIndent("     ");
        log("Regional_Client_Response" +
            encoder.convert(regionalClientResponse));
        if (regionalClientResponse!.statuscode == 200) {
          Regional_Client_List.clear();
          Regional_ClientCode_List.clear();
          Regional_Client_List.add("Select Regional Client");
          Regional_ClientCode_List.add("Select Regional Client");
          for (int i = 0; i < regionalClientResponse.data!.length; i++) {
            Regional_Client_List.add(
                regionalClientResponse.data![i].name.toString());
            Regional_ClientCode_List.add(
                regionalClientResponse.data![i].id.toString());
          }
        } else if (regionalClientResponse.statuscode == 401) {
          Utility.auto_Logout();
        }
        update();
      } catch (e) {
        print(e);
        Utility.auto_Logout();
       /* if (e.toString().contains("401")) {
          Utility.auto_Logout();
        }*/
      }
    }
    return regionalClientResponse;
  }

  //Consignor Name
  Future<ConsignorNameResponse?> get_Consignor_Name(var regclient_id) async {
    ConsignorNameResponse? consignorNameResponse;
    var bool = await Utility.checkConnection(Get.context!);
    if (bool) {
      var encoder = new JsonEncoder.withIndent("     ");
      try {
        consignorNameResponse =
            await apiServices.Consigner_Name('Bearer $token', regclient_id);
        var encoder = new JsonEncoder.withIndent("     ");
        log("Consignor_Name_Response" + encoder.convert(consignorNameResponse));
        if (consignorNameResponse!.statuscode == 200) {
          Consignor_Name_List.clear();
          Consignor_NameCode_List.clear();
          Consignor_Name_List.add("Select Consignor Name");
          Consignor_NameCode_List.add("Select Consignor Name");
          for (int i = 0; i < consignorNameResponse.data!.length; i++) {
            Consignor_Name_List.add(
                consignorNameResponse.data![i].nickName.toString());
            Consignor_NameCode_List.add(
                consignorNameResponse.data![i].id.toString());
          }
        } else if (consignorNameResponse.statuscode == 401) {
          Utility.auto_Logout();
        }
        update();
      } catch (e) {
        print(e);
        Utility.auto_Logout();
       /* if (e.toString().contains("401")) {
          Utility.auto_Logout();
        }*/
      }
    }
    return consignorNameResponse;
  }

  //Verify LR
  Future<VerifyLrResponse?> Verify_LR() async {
    VerifyLrResponse? verifyLrResponse;
    var bool = await Utility.checkConnection(Get.context!);
    if (bool) {
      Utility.bkdisable =
          Utility.progressDialog(Get.context!, true, "Please Wait...");
      var encoder = new JsonEncoder.withIndent("     ");
      log("VerifyLR_req  " + LR_numberController.text.toString());
      try {
        if (LR_numberController.text.toString().isEmpty) {
          print(Regional_ClientCode_List[
              Regional_Client_List.indexOf(reginalClient_Value)]);
          print(Consignor_NameCode_List[
              Consignor_Name_List.indexOf(consignorName_Value)]);
          print(Invoice_numberController.text.toString().trim());
          //verifyLrResponse = await apiServices.Verify_Invoice('Bearer $token', "138", "829", "240108015091");
          verifyLrResponse = await apiServices.Verify_Invoice(
              'Bearer $token',
              Regional_ClientCode_List[
                  Regional_Client_List.indexOf(reginalClient_Value)],
              Consignor_NameCode_List[
                  Consignor_Name_List.indexOf(consignorName_Value)],
              Invoice_numberController.text.toString().trim());
        } else {
          //verifyLrResponse = await apiServices.Verify_LR('Bearer $token', "1373451", "");
          verifyLrResponse = await apiServices.Verify_LR(
              'Bearer $token', LR_numberController.text.toString().trim(), "");
        }
        /*if (usertype.toString().toLowerCase() == "user") {
          print(Regional_ClientCode_List[Regional_Client_List.indexOf(reginalClient_Value)]);
          print(Consignor_NameCode_List[Consignor_Name_List.indexOf(consignorName_Value)]);
          print(Invoice_numberController.text.toString().trim());
          //verifyLrResponse = await apiServices.Verify_Invoice('Bearer $token', "138", "829", "240108015091");
           verifyLrResponse = await apiServices.Verify_Invoice('Bearer $token',Regional_ClientCode_List[Regional_Client_List.indexOf(reginalClient_Value)],Consignor_NameCode_List[Consignor_Name_List.indexOf(consignorName_Value)],Invoice_numberController.text.toString().trim());
        } else {
          //verifyLrResponse = await apiServices.Verify_LR('Bearer $token', "1373451", "");
          verifyLrResponse = await apiServices.Verify_LR('Bearer $token', LR_numberController.text.toString().trim(), "");
        }*/

        log("VerifyLR_res  " + encoder.convert(verifyLrResponse));
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
        if (verifyLrResponse!.statuscode == 200) {
          if (verifyLrResponse.status.toString().toLowerCase() == "success") {
            Get.off(() => UploadPOD(), arguments: [
              {"LR_Number": verifyLrResponse.data!.consinment_no.toString()},
              {"verifyLrResponse": verifyLrResponse}
            ]);
            Utility.success_dialog("${verifyLrResponse.message}");
          } else if (verifyLrResponse.status.toString().toLowerCase() ==
              "error") {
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
        new TextButton(
          onPressed: () {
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
