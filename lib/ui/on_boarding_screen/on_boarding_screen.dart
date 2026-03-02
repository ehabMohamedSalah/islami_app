import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/utils/app_colors.dart';

import '../home/home_screen.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  OnBoardingPageState createState() => OnBoardingPageState();
}

class OnBoardingPageState extends State<OnBoardingPage> {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) =>   HomeScreen()),
    );
  }

  Widget _buildImage(String assetName, [double width = 250]) {
    return Image.asset(
      assetName,
      width: width,
      alignment: Alignment.bottomCenter,
    );
  }

  @override
  Widget build(BuildContext context) {
    const bodyStyle = TextStyle(fontSize: 19.0);

    final pageDecoration = PageDecoration(
      titleTextStyle: const TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
      bodyTextStyle: TextStyle(
        fontSize: 24,fontWeight: FontWeight.bold,color: AppColor.goldColor
      ),
      bodyPadding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: AppColor.blackColor,
      imagePadding: EdgeInsets.only( bottom: 500),
    );

    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: AppColor.blackColor,
      allowImplicitScrolling: true,
      autoScrollDuration: 3000,
      infiniteAutoScroll: true,
      globalHeader: Align(
        alignment: Alignment.topCenter,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 16,),
            child: _buildImage('assets/images/introduction_screen/islami_icon.png', 291),
          ),
        ),
      ),

      pages: [


        PageViewModel(

          titleWidget: Container(
              padding:  EdgeInsets.only(top: 200),
              child: _buildImage('assets/images/introduction_screen/first_onboarding.png',372.15)),

          decoration: pageDecoration,

          bodyWidget: Column(
        children: [
          SizedBox(height: 20,),
        Text("Welcome To Islami App",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: AppColor.goldColor),),
       ],
    ),

        ),
        PageViewModel(

          titleWidget: Container(
              padding:  EdgeInsets.only(top: 200),
              child: _buildImage('assets/images/introduction_screen/second_onboarding.png',372.15)),

          bodyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.start,
             children: [
               Text("Welcome To Islami App",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: AppColor.goldColor),),
SizedBox(height: 40,),
               Center(child: Text("We Are Very Excited To Have You\nIn Our Community",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: AppColor.goldColor),maxLines: 2,
                 overflow: TextOverflow.ellipsis, // لو النص أطول من سطرين
                 textAlign: TextAlign.center,)),
            ],
          ),
          decoration: pageDecoration,


        ),

        PageViewModel(

          titleWidget: Container(
              padding:  EdgeInsets.only(top: 200),
              child: _buildImage('assets/images/introduction_screen/third_onboarding.png',372.15)),

          bodyWidget: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(child: Text("Reading the Quran",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: AppColor.goldColor),)),
              SizedBox(height: 40,),
              Center(child: Text("Read, and your Lord is the Most Generous",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: AppColor.goldColor),
                maxLines: 2,
                overflow: TextOverflow.ellipsis, // لو النص أطول من سطرين
                textAlign: TextAlign.center),
              ),
            ],
          ),
          decoration: pageDecoration,


        ),
        PageViewModel(

          titleWidget: Container(
              padding:  EdgeInsets.only(top: 200),
              child: _buildImage('assets/images/introduction_screen/fourth_onboarding.png',372.15)),

          bodyWidget: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(child: Text("Bearish",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: AppColor.goldColor),)),
              SizedBox(height: 40,),
              Center(child: Text("Praise the name of your Lord, the Most High",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: AppColor.goldColor),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis, // لو النص أطول من سطرين
                  textAlign: TextAlign.center),
              ),
            ],
          ),
          decoration: pageDecoration,


        ),
        PageViewModel(

          titleWidget: Container(
              padding:  EdgeInsets.only(top: 200),
              child: _buildImage('assets/images/introduction_screen/fifth_onboarding.png',372.15)),

          bodyWidget: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(child: Text("Holy Quran Radio",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: AppColor.goldColor),)),
              SizedBox(height: 40,),
              Center(child: Text("You can listen to the Holy Quran Radio through the application for free and easily",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: AppColor.goldColor),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis, // لو النص أطول من سطرين
                  textAlign: TextAlign.center),
              ),
            ],
          ),
          decoration: pageDecoration,


        ),

      ],
      onDone: () => _onIntroEnd(context),
      onSkip: () => (){}, // You can override onSkip callback
      showSkipButton: true,
      skipOrBackFlex: 0,
      nextFlex: 0,
      showBackButton: true,
      showNextButton: true,

      //rtl: true, // Display as right-to-left
      back: Text("Back",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: AppColor.goldColor),),

      skip: const Text('', style: TextStyle(fontWeight: FontWeight.w600)),
      next: Text("Next",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: AppColor.goldColor),),
      done:  Text('Finish', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: AppColor.goldColor)),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: const EdgeInsets.all(16),
      controlsPadding: kIsWeb
          ? const EdgeInsets.all(12.0)
          : const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
      dotsDecorator: DotsDecorator(
        size: const Size(7.0, 7.0),
        color: AppColor.grayColor,
        activeSize: const Size(18.0, 7.0),
        activeColor: AppColor.goldColor,
        activeShape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(27.0)),
        ),
      ),
      dotsContainerDecorator: const ShapeDecoration(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
      ),
    );
  }
}
