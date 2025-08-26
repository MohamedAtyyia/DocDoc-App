import 'package:docdoc_app/Feature/category/screens/widget/item_all_category.dart';
import 'package:docdoc_app/Feature/home/data/model/specializat_data.dart';
import 'package:docdoc_app/Feature/see_all_deoctor/screen/see_all_doctor.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/material.dart';

class GridViewToShowAllCategory extends StatelessWidget {
  const GridViewToShowAllCategory({super.key, required this.specializatList});
  final List<SpecializationData> specializatList;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 2 / 2.3,
      ),
      itemCount: specializatList.length,
      itemBuilder: (context, index) => ItemAllCategory(
        onTap: () {
          title = specializatList[index].name;

          context.pushNamed(
            AppRoutName.seeAllDoctorScreen,
            arguments: specializatList[index].doctors,
          );
        },
        specializationModel: specializatList[index],
        enable: false,
      ),
    );
  }
}
