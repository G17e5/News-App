import 'package:flutter/material.dart';
import 'package:news_app/core/colors_Managers/colors_Managers.dart';

class ThemeManager{
  static final ThemeData light = ThemeData();
  static final ThemeData dark = ThemeData(
    scaffoldBackgroundColor: ColorsManagers.black
  );
}