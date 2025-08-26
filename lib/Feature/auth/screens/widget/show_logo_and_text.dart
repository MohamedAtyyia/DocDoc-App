import 'package:docdoc_app/core/util/assets.dart';
import 'package:docdoc_app/core/util/color.dart';
import 'package:flutter/material.dart';

class ShowLogogAndText extends StatelessWidget {
  const ShowLogogAndText({
    super.key,
    required this.title,
    required this.subtitle,
  });
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      // mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(child: Image.asset(Assets.splash, height: 72, width: 268)),
        const SizedBox(height: 16),

        Text(
          title,
          style: TextStyle(
            color: AppColor.primary,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          subtitle,
          style: TextStyle(
            color: AppColor.grey,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
