import 'package:flutter/cupertino.dart';
import 'package:news_app/feature/home/home.dart';
import 'package:news_app/feature/splash/splash.dart';

abstract class RoutesManager {
  static const String splash = "/splash";
  static const String home = "/Home";
  static Map<String, WidgetBuilder> routes = {
    splash: (context) => Splash(),
    home: (context) => Home(),
  };
}
