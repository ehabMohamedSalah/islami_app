import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_style.dart';

import '../../../../../utils/app_colors.dart';

class QuranTextFormField extends StatelessWidget {
  const QuranTextFormField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(

        hintStyle: AppTextStyle.whiteBold16,
        hintText: "Sura Name",

        prefixIcon: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            "assets/images/quran.png",
            color: AppColor.goldColor,
            height: 28,
            width: 28,
          ),

        ),

        border: outLineBorder(),
        enabledBorder: outLineBorder(),
        focusedBorder: outLineBorder(),
      ),
    );

  }


}
OutlineInputBorder? outLineBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide:BorderSide(
      style: BorderStyle.solid,
      color: AppColor.goldColor,
      width: 1,
    ),
  );
}
