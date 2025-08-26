import 'package:docdoc_app/core/data/local_data/flutter_secure_storafe.dart';
import 'package:docdoc_app/core/data/local_data/shared_preerences.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/app_const.dart';
import 'package:docdoc_app/core/util/assets.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool? onBoarding;
  @override
  void initState() {
    onBoarding = MySharedPrefrence.get(key: AppConst.onBoarding);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    navigateToNextScreen();
  }

  Future<void> navigateToNextScreen() async {
    await Future.delayed(Duration(seconds: 3), () {
      if (mounted) {
        if (LocalUserData.token != null) {
          context.pushReplacementNamed(AppRoutName.mainScreen);
        } else if (onBoarding == null) {
          context.pushReplacementNamed(AppRoutName.onBoardingScreen);
        } else {
          context.pushReplacementNamed(AppRoutName.loginScreen);
        }
      }
    });
  
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConst.paddingHorizntel,
        ),
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            Center(child: Image.asset(Assets.backGround)),
            Image.asset(Assets.splash, width: 268, height: 72),
          ],
        ),
      ),
    );
  }
}
