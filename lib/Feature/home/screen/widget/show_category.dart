import 'package:docdoc_app/Feature/home/manager/home_screen_cubit/home_screen_cubit.dart';
import 'package:docdoc_app/Feature/home/screen/widget/item_category.dart';
import 'package:docdoc_app/Feature/see_all_deoctor/screen/see_all_doctor.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShowCategory extends StatelessWidget {
  const ShowCategory({super.key});

  @override
  Widget build(BuildContext context) {
    var cuibt = context.read<HomeScreenCubit>();
    return BlocBuilder<HomeScreenCubit, HomeScreenState>(
      buildWhen: (previous, current) =>
          current is SpecializationLoading ||
          current is SpecializationSuccess ||
          current is SpecializationFailure,
      builder: (context, state) {
        if (state is SpecializationSuccess) {
          return listviewToShowCategory(cuibt);
        }
        return listviewToShowLoading();
      },
    );
  }

  SizedBox listviewToShowLoading() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) =>
            ItemCategory(enable: true, specializationModel: null),
      ),
    );
  }

  SizedBox listviewToShowCategory(HomeScreenCubit cuibt) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        itemCount: cuibt.specializationsResponse?.data.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => InkWell(
          onTap: () {
            title = cuibt.specializationsResponse!.data[index].name;
            // print(title);
            // return ;
            context.pushNamed(
              AppRoutName.seeAllDoctorScreen,
              arguments: cuibt.specializationsResponse?.data[index].doctors,
            );
          },
          child: ItemCategory(
            enable: false,
            specializationModel: cuibt.specializationsResponse!.data[index],
          ),
        ),
      ),
    );
  }
}
