import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/routes_Manager/routes_Manager.dart';
import 'package:news_app/core/theme/theme_manager.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(393, 852),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context,child)=> MaterialApp(
          initialRoute:RoutesManager.splash ,
          routes:RoutesManager.routes ,
          theme:ThemeManager.light ,
          themeMode:ThemeMode.dark ,
          darkTheme: ThemeManager.dark ,
          locale:Locale("en") ,
          debugShowCheckedModeBanner: false,
        )
    );
  }
}
