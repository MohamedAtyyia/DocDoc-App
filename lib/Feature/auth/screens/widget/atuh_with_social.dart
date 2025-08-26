import 'package:docdoc_app/core/util/assets.dart';
import 'package:flutter/material.dart';

class AuthWithSocial extends StatelessWidget {
  const AuthWithSocial({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        const SizedBox(height: 16),
        ShowDivider(title: title),
        Row(
        spacing: 12,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ItemAuthWithSocail(image: Assets.googel),
            ItemAuthWithSocail(image: Assets.faceBook),
            ItemAuthWithSocail(image:Assets.apple),
          ],
        ),
      ],
    );
  }
}

class ShowDivider extends StatelessWidget {
  const ShowDivider({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Expanded(child: Divider(thickness: 1.5)),
        Text(
          title,
          style: TextStyle(
            color: Color(0xff9E9E9E),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),

        Expanded(child: Divider(thickness: 1.5)),
      ],
    );
  }
}

class ItemAuthWithSocail extends StatelessWidget {
  const ItemAuthWithSocail({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Color(0xffF5F5F5),
      radius: 30,
      child: Image.asset(image, width: 32, height: 32),
    );
  }
}
