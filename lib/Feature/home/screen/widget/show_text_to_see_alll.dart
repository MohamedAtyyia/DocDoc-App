import 'package:docdoc_app/core/util/color.dart';
import 'package:flutter/material.dart';

class ShowTextSeeAll extends StatelessWidget {
  const ShowTextSeeAll({super.key, required this.title, required this.onTap});
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),

        InkWell(
          onTap: onTap,
          child: Text(
            'See All',
            style: TextStyle(fontWeight: FontWeight.w400, fontSize: 15,color: AppColor.primary,),
          ),
        ),
      ],
    );
  }
}
