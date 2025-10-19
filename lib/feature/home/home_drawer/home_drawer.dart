import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/colors_Managers/colors_Managers.dart';
import 'package:news_app/core/routes_Manager/routes_Manager.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key , required this.goToHome});
 final void Function() goToHome ;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(alignment: Alignment.center,
            width: double.infinity,
            height: 166.h,
            color: ColorsManagers.white,
            child: Text(
              "News App",
              style: GoogleFonts.inter(
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
          SizedBox(height: 16.h,),
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 8.0),
            child: InkWell(
              onTap: (){
                goToHome();
              },
              child: Row(
                children: [
                  Icon(Icons.home ,color: ColorsManagers.white,),
                  SizedBox(width: 12.w,),
                  Text(
                    "Go to Home",
                    style: GoogleFonts.inter(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: ColorsManagers.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h,),
          Divider(color: ColorsManagers.white,indent: 14, endIndent: 14,),
          SizedBox(height: 16.h,),
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Icon(Icons.dark_mode_rounded ,color: ColorsManagers.white,),
                SizedBox(width: 12.w,),
                Text(
                  "Theme",
                  style: GoogleFonts.inter(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: ColorsManagers.white,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                SizedBox(width: 12.w,),
                Text(
                  "Dark",
                  style: GoogleFonts.inter(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: ColorsManagers.white,
                  ),
                ),
                Spacer(),
                Switch(value: true, onChanged: (_){})
              ],
            ),
          ),
          SizedBox(height: 16.h,),
          Divider(color: ColorsManagers.white,indent: 14, endIndent: 14,),
          SizedBox(height: 16.h,),
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Icon(Icons.language ,color: ColorsManagers.white,),
                SizedBox(width: 12.w,),
                Text(
                  "Language",
                  style: GoogleFonts.inter(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: ColorsManagers.white,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                SizedBox(width: 12.w,),
                Text(
                  "English",
                  style: GoogleFonts.inter(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: ColorsManagers.white,
                  ),
                ),
                Spacer(),
                Switch(value: true, onChanged: (_){})
              ],
            ),
          ),
        ],
      ),
    );
  }
}
