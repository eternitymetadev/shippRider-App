import 'dart:ui';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:status_alert/status_alert.dart';
import 'package:shiprider/Util/Export.dart';

class Utility {

  static var bkdisable = false;
  //static const String base_url = 'https://shiprider.etfbeta.in/';
  //static const String base_url = 'https://test.shiprider.in/';
  //static const String base_url = 'https://ptl.etfbeta.in/';
  static const String base_url = 'https://test.shiprider.in/';
  static var isprofile = true;

  static var name = "",
      designation = "",
      status = "",
      employeeId = "",
      axId = "",
      iag_code = "",
      telephoneNo = "",
      location = "",
      state="";

  //Toolbar Title Style
  static TextStyle titlestyle =
  TextStyle(color: ColorsName.appcolor1, fontWeight: FontWeight.w500);

  //Toolbar Subtitle Style
  static TextStyle subtitlestyle = TextStyle(
      color: ColorsName.appcolor, fontSize: 17.0, fontWeight: FontWeight.w500);


  //Success Dialog
  static success_dialog(var msg) {
    AnimatedSnackBar(
      builder: ((context) {
        return MaterialAnimatedSnackBar(
          messageText: msg,
          type: AnimatedSnackBarType.success,
          foregroundColor: ColorsName.white,
          backgroundColor: ColorsName.suceescolor,
          titleTextStyle: TextStyle(
            color: ColorsName.white,
          ),
          messageTextStyle: TextStyle(color: ColorsName.white, fontSize: 16),
        );
      }),
    ).show(Get.context!);
  }

  //Error Dialog
  static error_dialog(var msg) {
    AnimatedSnackBar(
      builder: ((context) {
        return MaterialAnimatedSnackBar(
          messageText: msg,
          type: AnimatedSnackBarType.error,
          foregroundColor: ColorsName.white,
          backgroundColor: ColorsName.errorcolor,
          titleTextStyle: TextStyle(
            color: ColorsName.white,
          ),
          messageTextStyle: TextStyle(color: ColorsName.white, fontSize: 18),
        );
      }),
    ).show(Get.context!);
  }

  //Error Dialog
  static info_dialog(var msg) {
    AnimatedSnackBar(
      builder: ((context) {
        return MaterialAnimatedSnackBar(
          messageText: msg,
          type: AnimatedSnackBarType.info,
          foregroundColor: ColorsName.white,
          backgroundColor: ColorsName.warningcolor,
          titleTextStyle: TextStyle(
            color: ColorsName.white,
          ),
          messageTextStyle: TextStyle(color: ColorsName.white, fontSize: 18),
        );
      }),
    ).show(Get.context!);
  }

  //TextStyle18 bold hintcolor
  static TextStyle textstyle18_bold_hintcolor = TextStyle(
      fontSize: 18.0,
      color: ColorsName.hintcolor,
      fontWeight: FontWeight.bold,
      decoration: TextDecoration.none);

  //TextStyle18 bold hintcolor
  static TextStyle textstyle18_bold_textcolor1 = TextStyle(
      fontSize: 18.0,
      color: ColorsName.textcolor1_light,
      fontWeight: FontWeight.w500,
      decoration: TextDecoration.none);

  //TextStyle18 bold hintcolor
  static TextStyle textstyle18_bold_white = TextStyle(
      fontSize: 18.0,
      color: ColorsName.textcolor1_dark,
      fontWeight: FontWeight.w500,
      decoration: TextDecoration.none);

  //TextStyle18 Normal Textcolor
  static TextStyle textstyle18_normal_textcolor_ = TextStyle(
      fontSize: 18.0,
      color: ColorsName.textcolor,
      decoration: TextDecoration.none);

  //TextStyle18 Normal Textcolor
  static TextStyle textstyle18_normal_textcolor = TextStyle(
      fontSize: 18.0,
      color: ColorsName.textcolor1_light,
      decoration: TextDecoration.none);

  //TextStyle18 Normal Textcolor
  static TextStyle textstyle18_normal_white = TextStyle(
      fontSize: 18.0,
      color: ColorsName.textcolor1_dark,
      decoration: TextDecoration.none);

  //TextStyle18 bold hintcolor
  static TextStyle textstyle20_bold_hintcolor = TextStyle(
      fontSize: 20.0,
      color: ColorsName.hintcolor,
      fontWeight: FontWeight.bold,
      decoration: TextDecoration.none);

  //TextStyle22 bold hintcolor
  static TextStyle textstyle22_bold_textcolor1 = TextStyle(
      fontSize: 22.0,
      color: ColorsName.textcolor1_light,
      fontWeight: FontWeight.bold,
      decoration: TextDecoration.none);

  static Future<bool> checkConnection(BuildContext context) async {
    /*final List<ConnectivityResult> connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.mobile)) {
      return true;
    } else if (connectivityResult.contains(ConnectivityResult.wifi)) {
      return true;
    } else if (connectivityResult.contains(ConnectivityResult.ethernet)) {
      return true;
    } else if (connectivityResult.contains(ConnectivityResult.other)) {
      return true;
    }  else if (connectivityResult.contains(ConnectivityResult.none)) {
      customToast(
        msg: "No Internet Connection!",
        position: ToastGravity.BOTTOM,
      );
      return false;
    }
    customToast(
      msg: "No Internet Connection!",
      position: ToastGravity.BOTTOM,
    );
    return false;*/
    final List<ConnectivityResult> connectivityResult =
    await (Connectivity().checkConnectivity());

// This condition is for demo purposes only to explain every connection type.
// Use conditions which work for your requirements.
    if (connectivityResult.contains(ConnectivityResult.mobile)) {
      return true;
    } else if (connectivityResult.contains(ConnectivityResult.wifi)) {
      return true;
    } else if (connectivityResult.contains(ConnectivityResult.ethernet)) {
      return true;
    }
    customToast(
      msg: "No Internet Connection!",
      position: ToastGravity.BOTTOM,
    );
    return false;
  }

  //Email and Pan No. Regx
  static bool validateData(String type, String data) {
    try {
      if (type == "Pan") {
        return RegExp(r'^[A-Za-z]{3}[pP]{1}[A-Za-z]{1}[0-9]{4}[A-Za-z]{1}$')
            .hasMatch(data);
      } else if (type == "OrgPan") {
        return RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(data);
      } else if (type == "Email") {
        return RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]{2}")
            .hasMatch(data);
      } else if (type == "Gst") {
        return RegExp(
            "^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}")
            .hasMatch(data);
      } else if (type == "IFSC") {
        return RegExp(r'^[A-Za-z]{4}0[A-Z0-9]{6}$').hasMatch(data);
      } else if (type == "Name") {
        var newData = data.replaceAll(" ", "");
        return RegExp(r'^[A-Za-z]+$').hasMatch(newData);
      } else if (type == "Mobile") {
        return RegExp(r'^[0-9]+$').hasMatch(data);
      } else if (type == "NoSpecialChar") {
        return RegExp(r'^[A-Za-z0-9]+$').hasMatch(data);
      } else if (type == "Password") {
        return RegExp(
            r'^(?=.*[A-Za-z])(?=.*[0-9])(?=.*[~!@#%_^$&*+=])[A-Za-z0-9~!@#%^_*+=]{6,15}$')
            .hasMatch(data);
      }
    } catch (e) {
      print(e);
    }
    throw Exception("Exception Occur");
  }

  //Equalignore case
  static bool equalsIgnoreCase(String? string1, String? string2) {
    return string1!.toLowerCase() == string2!.toLowerCase();
  }

  //Add SharedPrefrences
  static addStringToSF(String? Key, String Value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString(Key!, Value);
  }

  //Clear SharedPrefrences
  static clearSharedPref() async {
    name = "";
    designation = "";
    status = "";
    employeeId = "";
    axId = "";
    iag_code = "";
    telephoneNo = "";
    location = "";
    state = "";
    isprofile = true;
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.clear();
  }

  // Method to show a success alert
  static void showSuccessAlert(BuildContext context, var msg) {
    StatusAlert.show(
      context,
      duration: Duration(seconds: 2),
      title: 'Success',
      subtitle: msg,
      configuration: IconConfiguration(icon: Icons.check),
    );
  }

  // Method to show an error alert
  static void showErrorAlert(BuildContext context, var msg) {
    StatusAlert.show(
      context,
      duration: Duration(seconds: 2),
      title: 'Error',
      subtitle: msg,
      configuration: IconConfiguration(icon: Icons.error),
    );
  }

  //set Sub Logo
  static String set_mainlogo(type) {
    if(type=="ma4"){
      return "assets/image/ship-rider-logo.png";
    }else if(type=="sd3"){
      return "assets/image/frontier-logo.png";
    }else if(type=="d2f"){
      return "assets/image/agri-wing-logo.png";
    }else{
      return "assets/image/frontier-logo.png";
    }
  }

  //set Sub Logo
  static String set_sublogo(type) {
    if(type=="ma4"){
      return "assets/image/fmc-logo.png";
    }else if(type=="sd3"){
      return "assets/image/fmc-logo.png";
    }else if(type=="d2f"){
      return "assets/image/d2f-logo.png";
    }else{
      return "assets/image/corteva-logo.png";
    }
  }

  //Calculate future30 days
  static Calculate_day(var lastWorkingDate) {
    List<String> monthlist = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    var parts = lastWorkingDate.split("-");
    var day = int.parse(parts[0]);
    var month = monthlist.indexOf(parts[1]) + 1;
    var year = int.parse(parts[2]);
    print("$day/$month/$year");
    var date = DateTime(year, month, day);
    var login_endDate = DateTime(date.year, date.month, date.day + 30);

    DateTime expirydate = login_endDate;
    DateTime currentdate = DateTime.now();
    var valDate = currentdate.isBefore(expirydate);
    print(valDate);
    return valDate;
  }

  static auto_Logout(){
    clearSharedPref();
    Get.offAll(() => Login());
  }

  //Log Out
  static LogOut(BuildContext context) {

    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text("Alert"),
      content: Text("Do you want to Logout?"),
      actions: <Widget>[
        new TextButton(
          onPressed: () {
            Get.back();
          },
          child: new Text('No'),
        ),
        new TextButton(
          onPressed: () {
            Get.back();
            clearSharedPref();
            Get.offAll(() => Login());
          },
          child: new Text('Yes'),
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

  //Exit from app
  static exit_app() {
    if (Utility.bkdisable) {} else {
      return (showDialog(
        context: Get.context!,
        builder: (context) =>
        new AlertDialog(
          title: new Text('Are you sure?'),
          content: new Text('Do you want to exit this App'),
          actions: <Widget>[
            new TextButton(
              onPressed: () => Get.back(),
              child: new Text('No'),
            ),
            new TextButton(
              onPressed: () => SystemNavigator.pop(),
              child: new Text('Yes'),
            ),
          ],
        ),
      ));
    }
  }

  /*//Round Double Value
  static String intformat(String val) {
    if (val.isNotEmpty) {
      var a = double.parse(val).toStringAsFixed(2);

      return a;

    }

    return "";
  }*/

  //Number Formatter
  static String numberformatter(String number) {
    if (number.isNotEmpty) {
      var value = double.parse(number);
      final myFormatter = new NumberFormat.simpleCurrency(locale: 'en_IN');
      var final_value = myFormatter.format(value);
      /* if (final_value.contains(".00")) {
        final_value = final_value.replaceAll(".00", "");
      }
      if (final_value == "") {
        final_value = "0";
      }*/
      return final_value;
    }else{
      return number;
    }

  }

  //Progress Bar dialog
  static bool progressDialog(BuildContext context, var bool, var msg) {
    EasyLoading.addStatusCallback((status) {
      //print('EasyLoading Status $status');
    });
    EasyLoading.instance
      ..displayDuration = Duration(seconds: 150)
      ..indicatorType = EasyLoadingIndicatorType.circle
      ..loadingStyle = EasyLoadingStyle.light
      ..indicatorSize = 55.0
      ..radius = 10.0
      ..loadingStyle = EasyLoadingStyle.custom
      ..progressColor = ColorsName.white
      ..backgroundColor = ColorsName.appcolor
      ..indicatorColor = ColorsName.white
      ..textColor = Colors.white
      ..maskColor = Colors.blue.withOpacity(0.5)
      ..userInteractions = false
      ..dismissOnTap = false
      ..customAnimation = CustomAnimation();
    if (bool == true) {
      EasyLoading.show(status: msg);
      bkdisable = true;
    } else {
      EasyLoading.dismiss();
      bkdisable = false;
    }
    //bkdisable is used for disabling  or enabling back button
    return bkdisable;
  }

  //set status
  static set_billstatus(var status) {
    if (status == 0) {
      return 'Deleted';
    } else if (status == 1) {
      return 'Created';
    } else if (status == 2) {
      return 'Submitted';
    } else if (status == 3) {
      return 'Approved';
    } else if (status == 4) {
      return 'Rejected';
    } else {
      return "";
    }
  }

  //set icon
  static set_billstatus_icon(var status) {
    if (status == 0) {
      return BootstrapIcons.trash;
    } else if (status == 1) {
      return BootstrapIcons.exclamation_triangle;
    } else if (status == 2) {
      return BootstrapIcons.check2_circle;
    } else if (status == 3) {
      return BootstrapIcons.patch_check;
    } else if (status == 4) {
      return BootstrapIcons.exclamation_triangle;
    } else {
      return BootstrapIcons.patch_check;
    }
  }

  //set icon
  static set_billstatus_color(var status) {
    if (status == 0) {
      return ColorsName.errorcolor;
    } else if (status == 0) {
      return ColorsName.warningcolor;
    } else if (status == 1) {
      return ColorsName.suceescolor;
    } else if (status == 2) {
      return ColorsName.submittedcolor_light;
    } else if (status == 3) {
      return ColorsName.suceescolor;
    } else if (status == 4) {
      return ColorsName.errorcolor;
    } else {
      return ColorsName.submittedcolor_light;
    }
  }

  //Month Name List
  static List<String> monthlist = [
    "",
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
  ];

  //set categories
  static set_category(var categoryId) {
    if (categoryId == 0) {
      return "All";
    } else if (categoryId == 1) {
      return "Fuel 2W";
    } else if (categoryId == 2) {
      return "2W Maintenance";
    } else if (categoryId == 3) {
      return "Fuel 4W";
    } else if (categoryId == 4) {
      return "4W Maintenance";
    } else if (categoryId == 5) {
      return "Lodging & Boarding";
    } else if (categoryId == 6) {
      return "Phone";
    } else if (categoryId == 7) {
      return "Food";
    } else if (categoryId == 8) {
      return "Public Transportation";
    } else if (categoryId == 9) {
      return "Miscellaneous";
    }else if (categoryId == 10) {
      return 'Toll Tax 4W';
    }else if (categoryId == 11) {
      return 'Electricity';
    }
  }
}

//Upper Case String
class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue,
      TextEditingValue newValue) {
    return newValue.copyWith(text: newValue.text.toUpperCase());
  }
}

class UpperCaseTextFormatter_firstcharacter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: capitalize(newValue.text),
      selection: newValue.selection,
    );
  }
}
String capitalize(String value) {
  if(value.trim().isEmpty) return "";
  return "${value[0].toUpperCase()}${value.substring(1).toLowerCase()}";
}

//Lower case String
class LowerCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue,
      TextEditingValue newValue) {
    return newValue.copyWith(text: newValue.text.toLowerCase());
  }
}

//Restrict space at first Position
class NoLeadingSpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue,
      TextEditingValue newValue,) {
    if (newValue.text.startsWith(' ')) {
      final String trimedText = newValue.text.trimLeft();
      return TextEditingValue(
        text: trimedText,
        selection: TextSelection(
          baseOffset: trimedText.length,
          extentOffset: trimedText.length,
        ),
      );
    }
    return newValue;
  }
}
