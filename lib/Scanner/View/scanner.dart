import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:shiprider/Scanner/Controller/scannerController.dart';
import 'package:shiprider/Util/Export.dart';


class Scanner extends StatelessWidget{
  final controller = Get.put(ScannerController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ScannerController>(
      init: ScannerController(),
      builder: (controller) {
        return MobileScanner(
          controller: controller.controller_sacn,
          onDetect: (capture) {
            Future.delayed(Duration(milliseconds: 500)).then(
                  (value) {
                final List<Barcode> barcodes = capture.barcodes;
                for (final barcode in barcodes) {
                  debugPrint('QR Found! ${barcode.rawValue}');
                  Get.off(()=>UploadPOD(), arguments: [
                    {"Qr_Data": barcode.rawValue}
                  ])!.then((value) => controller.controller_sacn.start());
                }
                controller.controller_sacn.stop();
              },
            );
          },
        );
      },
    );



  }

}