import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/tabs/quran/widget/sura_resourse.dart';

import '../../../../../utils/app_style.dart';

class SuraItem extends StatelessWidget {
  SuraItem({ required this.index});
  int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset("assets/images/sura_number.png",),
            Text("${index+1}",style: AppTextStyle.whiteBold16,),

          ],
        ),
        SizedBox(width: 24,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text( SuraResourse.englishQuranSurahs[index],style: AppTextStyle.whiteBold20,),
            Text(SuraResourse.AyaNumber[index],style: AppTextStyle.whiteBold14,),


          ],
        ),
        Spacer(),
        Text(SuraResourse.arabicAuranSuras[index],style: AppTextStyle.whiteBold20,),
      ],
    );
  }
}
