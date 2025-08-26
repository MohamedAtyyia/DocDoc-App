import 'package:cached_network_image/cached_network_image.dart';
import 'package:docdoc_app/core/util/assets.dart';
import 'package:docdoc_app/core/widget/shimmer.dart';
import 'package:flutter/material.dart';

class ShowImageNerwork extends StatelessWidget {
  const ShowImageNerwork({
    super.key,
    required this.urlImage,
    required this.width,
    required this.height,
  });
  final String urlImage;
  final double width;
  final double height;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(12),
      child: CachedNetworkImage(
        imageUrl: urlImage,
        placeholder: (context, url) => ShowShimmer(width: width, height: height),
        errorWidget: (cotext, url, error) =>
            Image.asset(Assets.error, width: width, height: height),
        width: width,
        height: height,
        fit: BoxFit.contain,
      ),
    );
  }
}
