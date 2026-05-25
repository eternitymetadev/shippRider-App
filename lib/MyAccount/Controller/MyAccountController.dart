import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shiprider/MyAccount/Model/Profile_Response.dart';
import '../../Util/Export.dart';

class MyAccountController extends GetxController {
  late Dio dio;
  late ApiServices apiServices;
  final GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();
  bool enabled = false;
  var token = "";
  var name = "",phone="",licenseNumber="",licenseImage="";


  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    dio = new Dio();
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
    name = prefs.getString("name") ?? "";
    phone = prefs.getString("phone") ?? "";
    licenseNumber = prefs.getString("licenseNumber") ?? "";
    licenseImage = prefs.getString("licenseImage") ?? "";
    if(Utility.isprofile){
      //get_profile_details();
    }else{
      enabled = false;
    }

    update();
  }

  //Profile
  Future<ProfileResponse?> get_profile_details() async {
    var bool = await Utility.checkConnection(Get.context!);
    ProfileResponse? profileResponse;
    if (bool) {
      try {
        enabled = true;
        var encoder = new JsonEncoder.withIndent("     ");
        log("Profile_req  " + 'Bearer $token');
        profileResponse = await apiServices.Profile_details('Bearer $token');
        log("Profile_res  " + encoder.convert(profileResponse));
        enabled = false;
        if(profileResponse!.statuscode==0){
          Utility.isprofile=false;
          Utility.name = profileResponse.user!.name.toString();
          Utility.designation = profileResponse.user!.designation.toString();
          Utility.status = profileResponse.user!.status.toString();
          Utility.employeeId = profileResponse.user!.employeeId.toString();
          Utility.axId = profileResponse.user!.axId.toString();
          Utility.iag_code = profileResponse.user!.iagCode.toString();
          Utility.telephoneNo = profileResponse.user!.telephoneNo.toString();
          Utility.location = profileResponse.user!.location.toString();
          Utility.state = profileResponse.user!.territory.toString();
        }else{
          if(profileResponse.statuscode==401){
            Utility.auto_Logout();
          }
          update();

        }

        update();
      } catch (e) {
        print(e);
      }
    }
    return profileResponse;
  }
}
