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

class PickupDropcontroller extends GetxController {
  late Dio.Dio dio;
  late ApiServices apiServices;
  final GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = new GlobalKey<FormState>();
  final GlobalKey<FormState> formKey1 = new GlobalKey<FormState>();
  var token = "";
  var driverID = "";
  var usertype = "";
  var Pickup_From_Value = "Select Pickup Branch";
  var Pickup_Drop_Value = "Select Pickup Drop Hub";
  var reginalClient_Value = "Select Regional Client";
  var consignorName_Value = "Select Consignor Name";
  var vehicleType_Value = "Select Vehicle Type";
  var vehicleNumber_Value = "Select Vehicle Number";
  var driverName_Value = "Select Driver Name";
  List<String> Pickup_From_List = ["Select Pickup Branch","Mohali","Chandigarh"];
  List<String> Pickup_FromCode_List = ["Select Pickup Branch","Mohali","Chandigarh"];
  List<String> Pickup_Drop_List = ["Select Pickup Drop Hub","Mohali","Chandigarh"];
  List<String> Pickup_DropCode_List = ["Select Pickup Drop Hub","Mohali","Chandigarh"];
  List<String> Regional_Client_List = ["Select Regional Client"];
  List<String> Regional_ClientCode_List = ["Select Regional Client"];
  List<String> Consignor_Name_List = ["Select Consignor Name"];
  List<String> Consignor_NameCode_List = ["Select Consignor Name"];
  List<String> Vehicle_Type_List = ["Select Vehicle Type"];
  List<String> Vehicle_TypeCode_List = ["Select Vehicle Type"];
  List<String> Vehicle_Number_List = ["Select Vehicle Number"];
  List<String> Vehicle_NumberCode_List = ["Select Vehicle Number"];
  List<String> Driver_Name_List = ["Select Driver Name"];
  List<String> Driver_NameCode_List = ["Select Driver Name"];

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
    update();
  }


}
