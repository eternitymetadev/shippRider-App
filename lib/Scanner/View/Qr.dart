import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:shiprider/Home/View/home.dart';
import 'package:shiprider/Scanner/Controller/QrController.dart';
import '../../Util/Color.dart';


class QrView extends StatelessWidget {
  final qrController =Get.put(QrController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<QrController>(
        init: QrController(),
        builder: (qrController){
      return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if (didPop) {
            return;
          }
          onWillPop();
        },
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: <Widget>[
                Expanded(flex: 4, child: _buildQrView(context)),
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Container(
                      alignment: Alignment.center,
                      height: 180,
                      color: ColorsName.textcolor,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                          if (qrController.result != null)
                            Text(
                                '')
                          else
                            const Text('QR Code Scanner',style: TextStyle(fontSize: 15,color: ColorsName.white),),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              FutureBuilder(
                                future: qrController.controller?.getFlashStatus(),
                                builder: (context, snapshot) {
                                  return  GestureDetector(
                                    onTap: () async {
                                      await qrController.controller?.toggleFlash();
                                      print("sahil"+snapshot.data.toString());
                                      qrController.update();
                                    },
                                    child: Icon(
                                      snapshot.data==true?Icons.flash_off:Icons.flash_on,
                                      color: ColorsName.white,
                                      size: 30,
                                    ),
                                  );//Text('Flash: ${snapshot.data}');
                                },
                              ),
                              SizedBox(width: 60,),
                              FutureBuilder(
                                future: qrController.controller?.getCameraInfo(),
                                builder: (context, snapshot) {
                                  if (snapshot.data != null) {
                                    return  GestureDetector(
                                      onTap: () async {
                                        await qrController.controller?.flipCamera();
                                        qrController.update();
                                      },
                                      child: Icon(
                                        Icons.sync,
                                        color: ColorsName.white,
                                        size: 30,
                                      ),
                                    );
                                  } else {
                                    return const Text('loading');
                                  }
                                },
                              )
                            ],
                          ),
            
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      );

    });
  }


  Widget _buildQrView(BuildContext context) {
    // For this example we check how width or tall the device is and change the scanArea and overlay accordingly.
    var scanArea = (MediaQuery.of(context).size.width < 400 ||
        MediaQuery.of(context).size.height < 400)
        ? 300.0
        : 300.0;
    // To ensure the Scanner view is properly sizes after rotation
    // we need to listen for Flutter SizeChanged notification and update controller
    return QRView(
      key: qrController.qrKey,
      onQRViewCreated: qrController.onQRViewCreated,
      overlay: QrScannerOverlayShape(
          borderColor: Colors.red,
          borderRadius: 10,
          borderLength: 30,
          borderWidth: 10,
          cutOutSize: scanArea),
      onPermissionSet: (ctrl, p) => qrController.onPermissionSet(context, ctrl, p),
    );
  }

  //Back Press
  Future<bool> onWillPop() async {
    try {
      Get.offAll(() => Home(), arguments: [
        {"profileshow": "false"}
      ]);
      //Utility.exit_app();
    } catch (e) {
      print(e);
    }
    return Future.value(false);
  }



}
