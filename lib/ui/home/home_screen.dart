import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/tabs/hadeth/hadeth/hadeth.dart';
import 'package:islami_app/ui/home/tabs/quran/quran_tab.dart';
import 'package:islami_app/ui/home/tabs/radio/radio/radio.dart';
import 'package:islami_app/ui/home/tabs/sebha/sebha/sebha.dart';
import 'package:islami_app/ui/home/tabs/time/time/time.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';

import '../on_boarding_screen/on_boarding_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex=0;

  List<Widget>tabs=[
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  List<String>background=[
    AppAssets.quranBackground,
    AppAssets.hadethBackground,
    AppAssets.sebhaBackground,
    AppAssets.radioBackground,
    AppAssets.timeBackground,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(background[selectedIndex]),fit: BoxFit.fill,

        ),
      ),
      child: Scaffold(

        bottomNavigationBar:BottomNavigationBar(
          onTap: (value) {
            selectedIndex=value;
            setState(() {

            });
          },
          type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon:selectedIcon(index: 0,image: AppAssets.quranBg) ,
                label: "Quran"
              ),
              BottomNavigationBarItem(
                  icon:selectedIcon(index: 1,image: AppAssets.hadethBg) ,
                  label: "Hadeth"
              ),
              BottomNavigationBarItem(
                  icon:selectedIcon(index: 2,image: AppAssets.sebhaBg) ,
                  label: "Sebha"
              ),
              BottomNavigationBarItem(
                  icon:selectedIcon(index: 3,image: AppAssets.radioBg) ,
                  label: "Radio"
              ),
              BottomNavigationBarItem(
                  icon:selectedIcon(index: 4,image: AppAssets.timeBg) ,
                  label: "Time"
              )
            ]
        )  ,

        body: Column(
           crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(AppAssets.logo,width: 291,height: 171,),
            Expanded(
                child: tabs[selectedIndex],
            ),

          ],
        ),
      ),
    );
  }

  Widget selectedIcon({required int index, required String image}) {
    return  index==selectedIndex?Container(
      width: 59,
         height: 34,
         decoration: BoxDecoration(
          color: AppColor.grayColor,
          borderRadius: BorderRadius.all(Radius.circular(66)),
        ),
        child: ImageIcon(AssetImage(image),size: 22,color: Colors.white,))
        : ImageIcon(AssetImage(image),size: 16,color: Colors.black);
  }
}
