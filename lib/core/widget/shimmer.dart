import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShowShimmer extends StatelessWidget {
  const ShowShimmer({super.key, required this.width, required this.height});
  final double width;
  final double height;
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300, // اللون الأساسي الفاتح
      highlightColor: Colors.grey.shade100, // اللون اللمعة الأخف
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }
}
