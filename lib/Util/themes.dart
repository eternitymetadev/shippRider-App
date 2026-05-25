import 'package:flutter/material.dart';
import 'package:shiprider/Util/Export.dart';

final lightTheme = ThemeData(
  useMaterial3: false,
  primaryColor:ColorsName.appcolor1,
  primarySwatch: ColorsName.PrimaryColor,
  brightness: Brightness.light,
  fontFamily: GoogleFonts.barlow().fontFamily,
  hintColor: ColorsName.hintcolor,
 // dialogBackgroundColor: ColorsName.white,
  scaffoldBackgroundColor: ColorsName.bg_light,

  appBarTheme: AppBarTheme(
    backgroundColor: ColorsName.white,
  ),
  visualDensity: VisualDensity.adaptivePlatformDensity,
);

final ThemeData darkTheme =  ThemeData(
  useMaterial3: false,
  primaryColor:ColorsName.appcolor,
  primarySwatch: ColorsName.PrimaryColor_dark,
  brightness: Brightness.dark,
  fontFamily: GoogleFonts.barlow().fontFamily,
  hintColor: ColorsName.hintcolor,
 // dialogBackgroundColor: ColorsName.appcolor,
  scaffoldBackgroundColor: ColorsName.bg_dark,
  appBarTheme: AppBarTheme(backgroundColor: ColorsName.bg_dark,),
  visualDensity: VisualDensity.adaptivePlatformDensity,
);