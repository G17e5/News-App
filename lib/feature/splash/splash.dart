import 'dart:async';

import 'package:flutter/material.dart';
import 'package:news_app/core/assets_Manager/assets_Managers.dart';
import 'package:news_app/core/routes_Manager/routes_Manager.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   Timer(Duration(seconds: 3), (){
     Navigator.pushReplacementNamed(context, RoutesManager.home);
   });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
           children: [
             Spacer(),
             Image.asset(ImageAssets.splashLogo),
             Spacer(),
             Image.asset(ImageAssets.newsBranding),
           ],
          ),
        ),
      ),
    );
  }
}
