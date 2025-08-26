import 'package:docdoc_app/Feature/home/data/model/specializat_data.dart';
import 'package:docdoc_app/Feature/home/manager/home_screen_cubit/home_screen_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ItemCategory extends StatelessWidget {
  const ItemCategory({
    super.key,
     this.specializationModel,
    required this.enable,
  });
  final SpecializationData? specializationModel;
  final bool enable;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeScreenCubit, HomeScreenState>(
      builder: (context, state) {
        return Skeletonizer(
          enabled: enable,
          child: Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Column(
              spacing: 12,
              children: [
                CircleAvatar(radius: 30, backgroundColor: Color(0xffF4F8FF)),
                Text(
                  specializationModel?.name?? "nulllll",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
