import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart' as Dio;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:shiprider/PRS/Model/Driver_Task_Response.dart';
import 'package:shiprider/Scanner/Model/Verify_LR_Response.dart' hide Data;
import 'package:shiprider/Verify_LR/Model/Consignor_Name_Response.dart'
    hide Data;
import 'package:shiprider/Verify_LR/Model/Regional_Client_Response.dart'
    hide Data;
import 'package:url_launcher/url_launcher.dart';
import '../../Util/Export.dart' hide Data;
import '../Model/Accept_Boxes_Response.dart' show AcceptBoxesResponse;

class PRScontroller extends GetxController {
  late Dio.Dio dio;
  late ApiServices apiServices;
  final GlobalKey<ScaffoldState> scaffoldKey = new GlobalKey<ScaffoldState>();
  TextEditingController Boxes_Controller = new TextEditingController();
  TextEditingController Invoices_Controller = new TextEditingController();
  late StateSetter setState;
  List<String> labels = ['Pending', 'Completed'];
  List<Data> All_task_list = [];
  List<Data> task_list = [];
  var selectedIndex = 0;
  var token = "";
  var driverID = "";
  var usertype = "";
  var phone = "";
  var no_data_vis = false;
  int? expandedIndex = 0;
  int Requested_boxes = 0;
  int selected_boxes = 0;
  int Requested_invoices = 0;
  int selected_invoices = 0;
  int Pendingcount = 0;
  int Completedcount = 0;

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
    phone = prefs.getString("phone") ?? "";
    Driver_Task_List();
    update();
  }

  //Hide/Show
  void toggleIndex(int index) {
    if (expandedIndex == index) {
      expandedIndex = null; // agar same click hua to close
    } else {
      expandedIndex = index; // dusra click hua to usko open karo
    }
    update();
  }

  //Call
  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  void increment() {
    setState(() {
      selected_boxes++;
      Boxes_Controller.text = selected_boxes.toString();
    });
    update();
  }

  void decrement() {
    setState(() {
      if (selected_boxes > 0) selected_boxes--;
      Boxes_Controller.text = selected_boxes.toString();
    });

    update();
  }

  void increment1() {
    setState(() {
      selected_invoices++;
      Invoices_Controller.text = selected_invoices.toString();
    });
    update();
  }

  void decrement1() {
    setState(() {
      if (selected_invoices > 0) selected_invoices--;
      Invoices_Controller.text = selected_invoices.toString();
    });

    update();
  }

  //Driver Task
  Future<DriverTaskResponse?> Driver_Task_List() async {
    DriverTaskResponse? driverTaskResponse;
    var bool = await Utility.checkConnection(Get.context!);
    if (bool) {
      no_data_vis = false;
      Utility.bkdisable =
          Utility.progressDialog(Get.context!, true, "Please Wait...");
      var encoder = new JsonEncoder.withIndent("     ");
      print(token+"  "+phone);
      try {
        driverTaskResponse = await apiServices.Driver_Task('Bearer $token', phone);
        log("Task_res  " + encoder.convert(driverTaskResponse));
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
        All_task_list.clear();
        task_list.clear();
        no_data_vis = true;
        if (driverTaskResponse!.statuscode == 200) {
          All_task_list = driverTaskResponse.data!;
          Pendingcount = All_task_list
              .where((item) => item.drivertask_status == 2)
              .length;
          labels.clear();
          labels.add("Pending" + " (" + Pendingcount.toString() + ")");
          Completedcount = All_task_list
              .where((item) => item.drivertask_status == 5)
              .length;
          labels.add("Completed" + " (" + Completedcount.toString() + ")");
          task_list = All_task_list
              .where((task) => task.drivertask_status == 2)
              .toList();
          update();
        } else if (driverTaskResponse.statuscode == 401) {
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
    return driverTaskResponse;
  }

  //Accept Request
  Future<AcceptBoxesResponse?> Accept_Request(var drivertaskId) async {
    AcceptBoxesResponse? acceptBoxesResponse;
    var bool = await Utility.checkConnection(Get.context!);
    if (bool) {
      Utility.bkdisable =
          Utility.progressDialog(Get.context!, true, "Please Wait...");
      var encoder = new JsonEncoder.withIndent("     ");
      log("Accept_req  " + drivertaskId + "   " + selected_invoices.toString() +
          "   " + selected_boxes.toString());
      try {
        //verifyLrResponse = await apiServices.Verify_LR('Bearer $token', "1373451", "");
        acceptBoxesResponse = await apiServices.Accept_Request(
            'Bearer $token', drivertaskId, selected_invoices.toString(),
            selected_boxes.toString());
        log("Accept_res  " + encoder.convert(acceptBoxesResponse));
        Utility.bkdisable =
            Utility.progressDialog(Get.context!, false, "Please Wait...");
        if (acceptBoxesResponse!.success == true) {
          Show_Alert_Dialog(
              Get.context!, selected_boxes, acceptBoxesResponse.message);
          update();
        } else if (acceptBoxesResponse.statuscode == 401) {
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
    return acceptBoxesResponse;
  }

  //Dialog
  Show_Alert_Dialog(BuildContext context, selected_boxes, String? message) {
    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text("Alert"),
      //content: Text("Accepting pickup request for ${selected_boxes} boxes."),
      content: Text(message!),
      actions: <Widget>[
        /*new TextButton(
          onPressed: () {
            Get.back();
          },
          child: new Text('Cancel'),
        ),*/
        new TextButton(
          onPressed: () {
            Get.back();
            Driver_Task_List();
          },
          child: new Text('Ok'),
        ),
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }


}
