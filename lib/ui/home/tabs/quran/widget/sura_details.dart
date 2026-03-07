import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/tabs/quran/widget/sura_resourse.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_style.dart';
import 'package:flutter/services.dart';

class SuraDetails extends StatefulWidget {

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  String sura="";
  List<String>listVerses=[];

  @override
  Widget build(BuildContext context) {

    int indexArg=ModalRoute.of(context)!.settings.arguments as int;
    listVerses.isEmpty?loadSuraFile(indexArg):null;
    return Container(
      decoration: BoxDecoration(
 color: AppColor.blackColor
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text(SuraResourse.englishQuranSurahs[indexArg],style: AppTextStyle.goldBold20,),
        ),
        body:  Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Image.asset("assets/images/img_left_corner.png"),
                Text(SuraResourse.arabicAuranSuras[indexArg],style: AppTextStyle.goldBold24,),
                Image.asset("assets/images/img_right_corner.png"),
              ],),
              (sura.isEmpty)?Center(child: CircularProgressIndicator(),)
                  :

                  Expanded(child: Text(sura,style: AppTextStyle.goldBold20,textDirection:TextDirection.rtl ,textAlign:TextAlign.right ,)),
            ],
          ),
        ),
      ),
    );
  }

  loadSuraFile(int index)async{
    String fileContent=await rootBundle.loadString("assets/files/${index+1}.txt");
    List<String> suraLines =fileContent.split("\n"); //asemhom 3ala asas al line al gded
    for(int i=0;i<suraLines.length;i++) {
      if(suraLines[i].trim().isNotEmpty){
        suraLines[i] += "${i+1}";
        sura = suraLines.join(" ")  ;

      }

    }

    setState(() {});
return sura;


    }
}
