import 'package:docdoc_app/core/util/assets.dart';
import 'package:flutter/material.dart';

class ShowImageDoctorAndLogo extends StatelessWidget {
  const ShowImageDoctorAndLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(Assets.splash, width: 141, height: 48),
        const SizedBox(height: 20),
        Stack(
          children: [
            Image.asset(Assets.backGround),

            Container(
              foregroundDecoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.white, Colors.white.withAlpha(0)],
                  stops: [0.14, 0.4],
                ),
              ),
              child: Image.asset(Assets.doctor),
            ),
          ],
        ),
      ],
    );
  }
}
