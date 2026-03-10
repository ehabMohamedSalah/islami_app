import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/tabs/quran/widget/sura_item.dart';
import 'package:islami_app/ui/home/tabs/quran/widget/sura_resourse.dart';
import 'package:islami_app/ui/home/tabs/quran/widget/text_form_field.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_style.dart';

class QuranTab extends StatefulWidget {

  @override
  State<QuranTab> createState() => _QuranTabState();
}
List<int>surasFilter=List.generate(113,  (index) => index,);

class _QuranTabState extends State<QuranTab> {
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuranTextFormField(
            onChanged: (String suraName) {
              suraSearch(suraName);
            },
          ),
          SizedBox(height: height*0.02,),
          Text("Most Recently",style: AppTextStyle.whiteBold16,),
          SizedBox(height: height*0.01,),
          SizedBox(
            height: height*0.17,
             child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
               return Container(
                 width: width*0.65,
                   decoration: BoxDecoration(
                    color: AppColor.goldColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                                  Text("Al-Anbiya",style: AppTextStyle.blackBold24,),
                                  Text("الانبياء",style: AppTextStyle.blackBold24,),
                                  Text("112 Verses",style: AppTextStyle.blackBold14,),



                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Image.asset("assets/images/most_recent.png",
                        ),
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(width: 5,),
              itemCount: 10,
            ),
          ),
          SizedBox(height: 10,),
          Text("Suras List",style: AppTextStyle.whiteBold16,),
          SizedBox(height: 10,),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(0),
              itemBuilder:  (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.suraDetails,arguments: surasFilter[index]);
                  },
                  child: SuraItem(
                    index: surasFilter[index],
                  ),
                );
              },
              separatorBuilder:  (context, index) => Divider(
                color: AppColor.whiteColor,
                indent: 16,
                endIndent: 16,
              ),
              itemCount: surasFilter.length,
            ),
          ),



        ],
      ),
    );
  }

  void suraSearch(String suraName) {
    List<int>indexx=[];

    //search in arabicList
    for(int i=0;i<SuraResourse.arabicAuranSuras.length;i++){
      if(SuraResourse.arabicAuranSuras[i].toLowerCase().contains(suraName.toLowerCase())){
        indexx.add(i);
        print(SuraResourse.arabicAuranSuras[i].contains(suraName));
      }
    }

    //search in englishList
    for(int i=0;i<SuraResourse.englishQuranSurahs.length;i++){
      if(SuraResourse.englishQuranSurahs[i].toLowerCase().contains(suraName.toLowerCase())){
        indexx.add(i);
        print(SuraResourse.englishQuranSurahs[i].contains(suraName));

      }
    }

    surasFilter=indexx;
    setState(() {

    });
  }
}
