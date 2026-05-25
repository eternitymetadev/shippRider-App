import 'package:flutter/material.dart';
import 'package:month_year_picker/month_year_picker.dart';
import 'Util/Export.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'Util/theme_controller.dart';

void main() {
  // Initialize the ThemeController
  Get.put(ThemeController());
  // Edge-to-edge mode enable
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // Get the ThemeController instance
    final ThemeController themeController = Get.find();
    return Obx(() {
    return GetMaterialApp(
    debugShowCheckedModeBanner: false,
      theme: themeController.currentTheme,
      /*theme: ThemeData(useMaterial3: false,
        colorScheme: ColorScheme.light(primary: ColorsName.appcolor1),
        //   buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: ColorsName.appcolor,
          selectionHandleColor: ColorsName.appcolor,
        ),textTheme: GoogleFonts.nunitoSansTextTheme(),primaryColor:ColorsName.appcolor1,primarySwatch: ColorsName.PrimaryColor,hintColor: ColorsName.hintcolor,  visualDensity: VisualDensity.adaptivePlatformDensity,),*/
      home: Splash_Screen(),
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        MonthYearPickerLocalizations.delegate,
      ],
      builder: EasyLoading.init(),
    );
  });
}
}


class Splash_Screen extends StatelessWidget {
  final controller = Get.put(MainController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainController>(
        init: MainController(),
        builder: (controller) {
          return Scaffold(
              extendBodyBehindAppBar: false,
              key: controller.scaffoldKey,
              body: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/image/splashcreen.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
              ));
        });
  }


}
