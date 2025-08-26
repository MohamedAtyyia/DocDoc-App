import 'package:docdoc_app/Feature/onboarding/screen/widget/show_descriptipn.dart';
import 'package:docdoc_app/Feature/onboarding/screen/widget/show_image_doctor_and_logo.dart';
import 'package:docdoc_app/core/data/local_data/shared_preerences.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/app_const.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/widget/custom_bottom.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConst.paddingHorizntel,
        ),
        child: ListView(
          children: [
            SizedBox(height: context.height * .1),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                ShowImageDoctorAndLogo(),
                Positioned(bottom: -35, child: ShowDescribtion()),
              ],
            ),

             SizedBox(height: context.height* .1),
            CustomBottom(title: 'Get Started', onTap: (){
              MySharedPrefrence.setData(key: AppConst.onBoarding, value: true);
              context.pushReplacementNamed(AppRoutName.loginScreen);
            }),
          ],
        ),
      ),
    );
  }
}

