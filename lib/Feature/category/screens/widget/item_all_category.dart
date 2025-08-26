import 'package:docdoc_app/Feature/home/data/model/specializat_data.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ItemAllCategory extends StatelessWidget {
  const ItemAllCategory({
    super.key,
    this.specializationModel,
    required this.enable,  this.onTap,
  });
  final SpecializationData? specializationModel;
  final bool enable;

  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: enable,
      child: Padding(
        padding: const EdgeInsets.only(right: 18),
        child:InkWell(
          onTap: onTap,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 12,
            children: [
              CircleAvatar(radius: 30, backgroundColor: Color(0xffF4F8FF)),
              Text(
                specializationModel?.name ?? "nulllll",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),

      ),
    );
  }
}
