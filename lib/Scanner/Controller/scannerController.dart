import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'package:get/get.dart';

import '../../Util/Export.dart';

class ScannerController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();

  final controller_sacn = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
    detectionSpeed: DetectionSpeed.noDuplicates,
  );



  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.bottom]);
    controller_sacn.start();
    FocusManager.instance.primaryFocus?.unfocus();
    super.onInit();
  }

  @override
  void dispose() {
    controller_sacn.dispose();
    scaffoldKey.currentState!.dispose();
    super.dispose();
  }



}
