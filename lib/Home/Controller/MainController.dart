import 'dart:async';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shiprider/Authentication/View/login.dart';
import 'package:shiprider/Home/View/home.dart';

class MainController extends GetxController
    with GetSingleTickerProviderStateMixin {
  String? registered="";
  late AnimationController aniMationController;
  late AnimationController animcontroller;
  Tween<double> tween = Tween(begin: 1, end: 2);

  final GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();

  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom]);
    /*aniMationController = AnimationController(
        duration: const Duration(milliseconds: 700), vsync: this);
    aniMationController.repeat(reverse: true);*/
    animcontroller = AnimationController(
      vsync: this,
      lowerBound: 0.5,
      duration: Duration(seconds: 3),
    )..repeat();
    getShared_Pref();
    update();
    super.onInit();
  }

  @override
  void dispose() {
    scaffoldKey.currentState!.dispose();
    aniMationController.dispose();
    super.dispose();
  }

  //Get SharedPrefences
  getShared_Pref() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    registered = prefs.getString("registered") ?? "";
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    if (registered == "true") {
      Timer(const Duration(seconds: 2), () {
        Get.offAll(()=>Home(),arguments: [{"profileshow":"false"}]);
      });

    } else {
    Timer(const Duration(seconds: 2), () {
      Get.offAll(()=>Login());
    });
    }

  }


  @override
  void onClose() {
    super.onClose();
    aniMationController.dispose();
  }
}
