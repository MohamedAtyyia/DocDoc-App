import 'package:docdoc_app/core/util/color.dart';
import 'package:flutter/material.dart';

class ShowDescribtion extends StatelessWidget {
  const ShowDescribtion({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Best Doctor',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 32,
            color: AppColor.primary,
          ),
        ),
        Text(
          'Appointment App',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 32,
            color: AppColor.primary,
          ),
        ),
        const SizedBox(height: 18),

        Text(
          'Manage and schedule all of your medical appointments easily ',
          style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
        ),
        Text(
          'with Docdoc to get a new experience.',
          style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
        ),
        // CustomBottom(title: 'Get Started', onTap: () {}),
      ],
    );
  }
}

