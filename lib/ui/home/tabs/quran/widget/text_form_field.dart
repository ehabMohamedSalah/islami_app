import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_style.dart';

import '../../../../../utils/app_colors.dart';

class QuranTextFormField extends StatelessWidget {
  void Function(String)? onChanged;
  QuranTextFormField({this.onChanged});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: AppTextStyle.whiteBold16,
      cursorColor: AppColor.goldColor,
      mouseCursor: MouseCursor.uncontrolled,


      onChanged: onChanged,
      decoration: InputDecoration(
        focusColor: AppColor.whiteColor,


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
        focusedBorder: outLineBorder(

        ),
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
