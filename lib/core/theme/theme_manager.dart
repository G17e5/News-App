import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/colors_Managers/colors_Managers.dart';

class ThemeManager{
  static final ThemeData light = ThemeData();
  static final ThemeData dark = ThemeData(
    appBarTheme: AppBarTheme(
        backgroundColor: ColorsManagers.black,
        foregroundColor: ColorsManagers.white,
        titleTextStyle: GoogleFonts.inter(
            fontSize: 20.sp,fontWeight: FontWeight.w500 , color: ColorsManagers.white,
        ),centerTitle: true
    ),

    scaffoldBackgroundColor: ColorsManagers.black,
    drawerTheme:DrawerThemeData(
      backgroundColor: ColorsManagers.black
    )
  );
}