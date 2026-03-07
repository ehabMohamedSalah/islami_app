import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/home_screen.dart';
import 'package:islami_app/ui/home/tabs/quran/widget/sura_details.dart';
import 'package:islami_app/ui/on_boarding_screen/on_boarding_screen.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //initialRoute:AppRoutes.onBoarding ,
      initialRoute:AppRoutes.homeRoutes ,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,

      routes: {
        AppRoutes.homeRoutes:(context)=>HomeScreen(),
        AppRoutes.onBoarding:(context)=>OnBoardingPage(),
        AppRoutes.suraDetails:(context)=>SuraDetails(),
      },

    );
  }
}

