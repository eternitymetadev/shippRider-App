import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart' as Dio;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:shiprider/CropAspectRatioPresetCustom.dart';
import 'package:shiprider/Home/View/home.dart';
import 'package:shiprider/Scanner/Model/Verify_LR_Response.dart';
import '../../Util/Export.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class UploadPODController extends GetxController {
  late Dio.Dio dio;
  late ApiServices apiServices;
  final GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = new GlobalKey<FormState>();
  var data = Get.arguments;
  TextEditingController remarksController = new TextEditingController();
  FocusNode remarksFocus = new FocusNode();
  var token = "";
  var driverID = "";
  var phone = "";
  var myFormat = DateFormat('yyyy-MM-dd');
  var LR_Number = "";
  VerifyLrResponse? verifyLrResponse;
  var Lr_Verify_Vis = false;

  var deliveryday = 0;
  var deliverymonth = 0;
  var deliveryyear = 0;
  //var lrNumber = "";
  var lrdate = "";
  var is_sale_return = "";
  var consignorName = "";
  var consignorAddress = "";
  var consigneeName = "";
  var consigneeAddress = "";
  var consigneeContact = "";
  var quantity = "";
  var weight = "";

  //POD
  var DocName = "Upload/Choose POD",
      DocExtension = "",
      Docpath = "",
      DocImage = "",
      DocisUrlPresent = false;
  late File? imageFile_Doc = null;

  //Read LR Number from Uploaded Docs
  File? image;
  String uploaded_lrNumber = '';
  bool isLoading = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    dio = new Dio.Dio();
    apiServices = ApiServices(dio);
    data = Get.arguments;
    LR_Number = data[0]["LR_Number"];
    verifyLrResponse = data[1]["verifyLrResponse"];
    print(
        LR_Number); //LR No:-1373701, LR Date: 26-09-2024, Dispatch From: BATHINDA, Delivery At: BHAGO KE

    //set Scanned Data
    lrdate = verifyLrResponse!.data!.consinmentDate.toString();
    is_sale_return = verifyLrResponse!.data!.is_sale_return.toString();
    consignorName = verifyLrResponse!.data!.client.toString();
    consigneeName = verifyLrResponse!.data!.conginee.toString();
    consigneeContact = verifyLrResponse!.data!.consigneeContact.toString();
    consigneeAddress = verifyLrResponse!.data!.congineeAddress.toString() +
        "," +
        verifyLrResponse!.data!.consigneeDistrict.toString() +
        "," +
        verifyLrResponse!.data!.consigneePincode.toString();
    weight = verifyLrResponse!.data!.weight.toString();
    quantity = verifyLrResponse!.data!.quantity.toString();
    Lr_Verify_Vis = true;
    if(verifyLrResponse!.data!.delivery_date.toString().isEmpty){
      DateTime now = DateTime.now();
      deliveryyear = now.year;
      deliverymonth = now.month;
      deliveryday = now.day;
    }else{
      var parts=verifyLrResponse!.data!.delivery_date.toString().split("-"); //"delivery_date": "2024-11-04",
      deliveryyear = int.parse(parts[0]);
      deliverymonth = int.parse(parts[1]);
      deliveryday = int.parse(parts[2]);
    }

    update();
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
    phone = prefs.getString("phone") ?? "";
    update();
  }

  //Upload POD
  Future<String> Upload_POD() async {
    var response;
    var bool = await Utility.checkConnection(Get.context!);
    if (bool) {
      Utility.bkdisable =
          Utility.progressDialog(Get.context!, true, "Please Wait...");
      var final_deliverymonth=deliverymonth.toString().length==1?"0"+deliverymonth.toString():deliverymonth.toString();
      var final_deliveryday=deliveryday.toString().length==1?"0"+deliveryday.toString():deliveryday.toString();
      update();
      var formData = Dio.FormData.fromMap({
        "lr_no": LR_Number.toString().trim(),
        "phone_no": phone.toString().trim(),
        "delivery_date": deliveryyear.toString() +
            "-" +
            final_deliverymonth.toString() +
            "-" +
            final_deliveryday.toString(),
        "pod": await Dio.MultipartFile.fromFile(imageFile_Doc!.path,
            filename: DocName.replaceAll("_", "")),
      });
      try {
        response = await dio.post(Utility.base_url + "api/upload-pod",
            data: formData,
            options: Dio.Options(
                headers: <String, String>{'Authorization': "Bearer ${token}"},
                contentType: 'image/png',
                receiveTimeout: Duration(seconds: 40),
                sendTimeout: Duration(seconds: 40)));
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
        print("UploadPOD_Response" + response.toString());
        if (response.data["status"].toString().toLowerCase() == "success") {
          Utility.success_dialog(response.data["message"].toString());
          try {
            Future.delayed(Duration.zero, () {
              Get.offAll(() => Home(), arguments: [
                {"profileshow": "false"}
              ]);
            });
          } catch (e) {
            print(e);
          }
          update();
        } else {
          if (response.data["statuscode"] == 401) {
            Utility.auto_Logout();
          } else {
            var msg = response.data["message"].toString();
            Utility.error_dialog("${msg}");
          }
        }
      } catch (e) {
        print(e);
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
        if (e.toString().contains("401")) {
          Utility.auto_Logout();
        }
      }
      return response.toString();
    }
    return "";
  }

  //Delivery Date
  Future<void> set_Delivery_Date(var from) async {
    DateTime now = DateTime.now();
    var day, month, year;
    var day1, month1, year1;
    if (deliveryyear != 0) {
      year = deliveryyear;
      month = deliverymonth;
      day = deliveryday;

      if (lrdate.isNotEmpty) {
        var parts = lrdate.toString().split('-');
        year1 = int.parse(parts[0]);
        month1 = int.parse(parts[1]);
        day1 = int.parse(parts[2]);
      } else {
        year1 = now.day;
        month1 = now.month;
        day1 = now.year;
      }
    }

    final DateTime? picked = await showDatePicker(
        context: Get.context!,
        initialDate: DateTime(year, month, day),
        firstDate: DateTime(year1, month1, day1),
        lastDate: DateTime(now.year, now.month, now.year + 1),
        helpText: "Select Delivery Date");
    if (picked != null) {
      var parts = '${myFormat.format(picked).trim()}'.split('-');
      deliveryyear = int.parse(parts[0]);
      deliverymonth = int.parse(parts[1]);
      deliveryday = int.parse(parts[2]);
      update();
    }
  }

  //Picture Dialog
  void showPictureSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15))),
      isScrollControlled: false,
      // set this to true
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          builder: (_, scontroller) {
            return Padding(
              padding: EdgeInsets.only(left: 10, right: 10, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  customText(
                      text: "Upload Documents",
                      color: ColorsName.textcolor1_light,
                      size: 18,
                      fontWeight: FontWeight.bold),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          customText(
                              text: "Camera",
                              fontWeight: FontWeight.w400,
                              size: 15,
                              color: ColorsName.textcolor1_light),
                          IconButton(
                              onPressed: () {
                                Get.back();
                                selectImage("Camera");
                              },
                              icon: Icon(
                                Icons.camera_alt,
                                color: ColorsName.appcolor1,
                                size: 40,
                              ))
                        ],
                      ),
                      Column(
                        children: [
                          customText(
                              text: "Gallery",
                              fontWeight: FontWeight.w400,
                              size: 15,
                              color: ColorsName.textcolor1_light),
                          IconButton(
                              onPressed: () {
                                Get.back();
                                selectImage("Gallery");
                              },
                              icon: Icon(
                                Icons.photo,
                                color: ColorsName.appcolor1,
                                size: 40,
                              ))
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  //Select Image
  Future selectImage(var upload_from) async {
    if (upload_from == "Camera") {
      try {
        _getFromCamera(upload_from);
      } catch (e) {
        var status = await Permission.camera.status;
        if (status.isDenied) {
          print("Accces Denied");
          permissionDialog(
              title: "Camera Permission",
              message:
              "This App needs Camera access to take Pictures for Upload");
        } else {
          print("Exception Occur");
        }
      }
    } else if (upload_from == "Gallery") {
      try {
        _getFromGallery();
      } catch (e) {
        PermissionStatus status;
        if (Platform.isAndroid) {
          status = await Permission.storage.status;
        } else {
          status = await Permission.photos.status;
        }
        if (status.isDenied) {
          print("Access Denied");
          permissionDialog(
              title: "Media Permission",
              message:
              "This App needs access of Media Library/Gallery for Uploading Documents");
        } else {
          print("Exception Occur");
        }
      }
    }
  }

  //App Permissions
  permissionDialog({String? title, String? message}) {
    showDialog(
        context: Get.context!,
        builder: (BuildContext context) => AlertDialog(
          title: Text(title!),
          content: Text(message!),
          actions: <Widget>[
            CupertinoDialogAction(
              child: const Text('Deny'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            CupertinoDialogAction(
              child: const Text('Settings'),
              onPressed: () {
                Get.back();
                openAppSettings();
              },
            ),
          ],
        ));
  }

  //Get from camers
  _getFromCamera(upload_from) async {
    var pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 1800,
      maxHeight: 1800,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      _cropImage(File(pickedFile.path), upload_from);
    }
  }

  // Get from gallery
  _getFromGallery() async {
    //According to Extension
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      compressionQuality: 80,
      allowedExtensions: ['jpg', 'pdf', 'png', 'jpeg'],
    );
    if (result != null) {
      File file = File(result.files.single.path!);
      // PlatformFile file = result.files.first;
      print(result.files.single.name);
      // print(result.files.single.bytes!);
      print(result.files.single.size);
      print(result.files.single.extension!);
      print(result.files.single.path!);
      final bytes = result.files.single.size;
      final kb = bytes / 1024;
      final mb = kb / 1024;
      double final_size = mb.toPrecision(2); // 2.35
      print("File_Size_in_mb" + final_size.toString());
      print("File_Size_in_kb" + kb.toString());

      if (result.files.single.extension!.toLowerCase().contains("pdf")) {
        if (final_size > 4) {
          Utility.info_dialog(
              "The file is too large. Allowed maximum size is 4 MB.");
        } else {
          imageFile_Doc = File(file.path);
          readFile(result.files.single.path.toString(),
              result.files.single.extension!, result.files.single.name!);
          update();
        }
      } else if (result.files.single.extension!.toLowerCase().contains("jpg") ||
          result.files.single.extension!.toLowerCase().contains("jpeg") ||
          result.files.single.extension!.toLowerCase().contains("pdf") ||
          result.files.single.extension!.toLowerCase().contains("png")) {
        _cropImage_Gallery(File(file.path), result.files.single.extension!,
            result.files.single.name);
      } else {
        Utility.info_dialog("Invalid File Format!!");
      }
    } else {
      // User canceled the picker
    }
  }

  //Crop Captured Image
  Future<Null> _cropImage(File? imageFile_, upload_from_) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile_!.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarColor: ColorsName.appcolor1,
          toolbarWidgetColor: Colors.white,
          statusBarColor: ColorsName.statusbarcolor,
          toolbarTitle: "Image Crop",
          backgroundColor: ColorsName.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPresetCustom(),
          ],
        ),
        IOSUiSettings(
          title: 'Image Crop',
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPresetCustom(),
          ],
        ),
        WebUiSettings(
          context: Get.context!,
          presentStyle: WebPresentStyle.dialog,
          size: const CropperSize(
            width: 520,
            height: 520,
          ),
        ),
      ],
    );

    if (croppedFile != null) {
      File file = File(croppedFile.path);
      var bytes_size = file.lengthSync();
      final kb = bytes_size / 1024;
      final mb = kb / 1024;
      double final_size = mb.toPrecision(2); // 2.35
      print("File_Size_in_mb" + final_size.toString());
      print("File_Size_in_kb" + kb.toString());
      if (final_size > 4) {
        Utility.info_dialog(
            "The file is too large. Allowed maximum size is 4 MB.");
      } else {
        imageFile_Doc = File(croppedFile.path);
        DocExtension = imageFile_Doc!.path.split(".").last;
        DocName = DateTime.now().millisecondsSinceEpoch.toString() +
            "." +
            DocExtension;
        _recognizeTextAndExtractLR(imageFile_Doc!, DocExtension, DocName);
        update();
      }
    }
  }

  //Crop Gallery
  Future<Null> _cropImage_Gallery(
      File? imageFile_, String extension, String name) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile_!.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarColor: ColorsName.appcolor1,
          toolbarWidgetColor: Colors.white,
          statusBarColor: ColorsName.statusbarcolor,
          toolbarTitle: "Image Crop",
          backgroundColor: ColorsName.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPresetCustom(),
          ],
        ),
        IOSUiSettings(
          title: 'Image Crop',
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPresetCustom(),
          ],
        ),
        WebUiSettings(
          context: Get.context!,
          presentStyle: WebPresentStyle.dialog,
          size: const CropperSize(
            width: 520,
            height: 520,
          ),
        ),
      ],
    );
    if (croppedFile != null) {
      File file = File(croppedFile.path);
      var bytes_size = file.lengthSync();
      final kb = bytes_size / 1024;
      final mb = kb / 1024;
      double final_size = mb.toPrecision(2); // 2.35
      print("File_Size_in_mb" + final_size.toString());
      print("File_Size_in_kb" + kb.toString());
      if (final_size > 4) {
        Utility.info_dialog(
            "The file is too large. Allowed maximum size is 4 MB.");
      } else {
        Docpath = croppedFile.path;
        imageFile_Doc = File(croppedFile.path);
        _recognizeTextAndExtractLR(imageFile_Doc!, extension, name);
        update();
      }
    }
  }

  //Other than PDF Recognizer
  Future<void> _recognizeTextAndExtractLR(
      File imageFile, var extension, var name) async {
    isLoading = true;
    update();

    final inputImage = InputImage.fromFile(imageFile);
    final textRecognizer = TextRecognizer();

    try {
      final RecognizedText recognizedText =
      await textRecognizer.processImage(inputImage);
      String fullText = recognizedText.text;

      print("Recognize text ${fullText}");

      // Regular Expression to match a 7-digit number
      RegExp sevenDigitRegex = RegExp(r'\b\d{7}\b');

      final match = sevenDigitRegex.firstMatch(fullText);
      if (match != null) {
        uploaded_lrNumber = match.group(0) ?? '';
        print("Uploaded_LR_Number" + uploaded_lrNumber);
      } else {
        uploaded_lrNumber = 'No LR number found.';
      }

      DocExtension = extension;
      DocName = name;
      Uint8List bytes =
      File(imageFile_Doc!.path.toString()).readAsBytesSync();
      DocImage = base64Encode(bytes);

      /* if (LR_Number == uploaded_lrNumber) {
        DocExtension = extension;
        DocName = name;
        Uint8List bytes =
            File(imageFile_Doc!.path.toString()).readAsBytesSync();
        DocImage = base64Encode(bytes);
      } else {
        DocExtension = "";
        DocName = "Upload/Choose POD";
        DocImage = "";
        Utility.info_dialog(
            "LR Number doesn't match. Please Upload Valid POD Photo.");
      }*/
      update();
    } catch (e) {
      uploaded_lrNumber = "Error: $e";
      update();
    } finally {
      textRecognizer.close();
      isLoading = false;
      update();
    }
  }

  //PDF Recognizer
  readFile(String pdfFile, var extension, var name) {
    try {
      isLoading = true;
      update();
      final PdfDocument document =
      PdfDocument(inputBytes: File(pdfFile).readAsBytesSync());
      String fullText = PdfTextExtractor(document).extractText();

      RegExp sevenDigitRegex = RegExp(r'\b\d{7}\b');
      final match = sevenDigitRegex.firstMatch(fullText);
      if (match != null) {
        uploaded_lrNumber = match.group(0) ?? '';
        print("Uploaded_LR_Number" + uploaded_lrNumber);
        update();
      } else {
        uploaded_lrNumber = 'No LR number found.';
        update();
      }

      DocExtension = extension!;
      DocName = name;
      Uint8List bytes = imageFile_Doc!.readAsBytesSync();
      String bs64 = base64Encode(bytes);
      DocImage = bs64;


      /*if (LR_Number == uploaded_lrNumber) {
        DocExtension = extension!;
        DocName = name;
        Uint8List bytes = imageFile_Doc!.readAsBytesSync();
        String bs64 = base64Encode(bytes);
        DocImage = bs64;
      } else {
        DocExtension = "";
        DocName = "Upload/Choose POD";
        DocImage = "";
        Utility.info_dialog(
            "LR Number doesn't match. Please Upload Valid POD Photo.");
      }*/
      document.dispose();
      update();
    } catch (e) {
      print(e);
      update();
    } finally {
      isLoading = false;
      update();
    }
  }

  Uint8List convertBase64Image(String base64String) {
    return Base64Decoder().convert(base64String.split(',').last);
  }
}
