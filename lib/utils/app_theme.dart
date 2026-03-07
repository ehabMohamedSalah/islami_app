import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';

class AppTheme {
  static ThemeData darkTheme=ThemeData(
    scaffoldBackgroundColor: AppColor.transparent,

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColor.goldColor,
      selectedItemColor: AppColor.whiteColor,
      unselectedItemColor: AppColor.blackColor,
      showSelectedLabels: true,
      showUnselectedLabels: false,

      selectedLabelStyle: TextStyle(
fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white
      ),


    ),

    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColor.blackColor,
      iconTheme: IconThemeData(
        color: AppColor.goldColor,
      ),
    ),
  );


}