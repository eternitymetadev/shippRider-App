import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Util/Export.dart';

class HomeController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();
  var fullname_heading="";
  var data = Get.arguments;
  var profileshow="false";
  var usertype="";
  int currentTab=0;


  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    profileshow = data[0]["profileshow"];
    if(profileshow=="false"){
      currentTab=10;
    }
    update();
    print(profileshow);//LR N
    getShared_Pref();

    super.onInit();
  }

  //Get SharedPrefences
  getShared_Pref() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var name = prefs.getString("name") ?? "";
    usertype = prefs.getString("usertype") ?? "";
    //Splitting of Full Name
    try {
      var splitMy = name.split(' ');
      var firstName = splitMy[0];
      fullname_heading = firstName.substring(0, 1);
      var lastName = "";
      if (splitMy.length > 1) {
        lastName = splitMy[1];
        fullname_heading = firstName.substring(0, 1) + lastName.substring(0, 1);
      }
    } catch (e) {
      print(e);
    }
    update();
  }

  @override
  void dispose() {
    scaffoldKey.currentState!.dispose();
    super.dispose();
  }


}
