import 'package:docdoc_app/core/util/color.dart';
import 'package:flutter/material.dart';

class CustomBottom extends StatelessWidget {
  const CustomBottom({
    super.key,
    required this.title,
    this.width,
    required this.onTap,
    this.height,
    this.backGroundColor,
    this.borderColor,
    this.radius,
    this.textStyle
  });
  final double? width;
  final double? height;
  final Color? backGroundColor;
  final Color? borderColor;
  final double? radius;
  final TextStyle? textStyle;
  final String title;

  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        width: width ?? double.infinity,
        height: height ?? 50,
        decoration: BoxDecoration(
          border: BoxBorder.all(color: borderColor ?? AppColor.primary),
          color: backGroundColor ?? AppColor.primary,
          borderRadius: BorderRadius.circular(radius ?? 18),
        ),
        child: Text(
          title,
          style:textStyle ??  TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color:   Colors.white,
          ),
        ),
      ),
    );
  }
}
