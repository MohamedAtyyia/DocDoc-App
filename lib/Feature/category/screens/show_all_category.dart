import 'package:docdoc_app/Feature/booking/screens/widget/custom_app_bar.dart';
import 'package:docdoc_app/Feature/category/data/repo/home_repo_category_imple.dart';
import 'package:docdoc_app/Feature/category/manager/category_cubit.dart';
import 'package:docdoc_app/Feature/category/screens/widget/gerid_view_to_show_all_Category.dart';
import 'package:docdoc_app/Feature/category/screens/widget/grid_View_show_loading.dart';
import 'package:docdoc_app/Feature/category/screens/widget/show_error_message.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
 
class ShowAllCategory extends StatelessWidget {
  const ShowAllCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CategoryCubit(getIt.get<HomeRepoCategoryImple>())..getAllCategory(),
      child: Scaffold(
        appBar: CustomAppBar(title: 'All Categories'),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: BlocBuilder<CategoryCubit, CategoryState>(
            
            builder: (context, state) {
              if (state is GetAllCategoryIsSuccess) {
                return GridViewToShowAllCategory(specializatList: state.specializatList);
             
              } else if (state is GetAllCategoryIsFailure){
                return ShowErorrMessage(errorMessage: state.errorMessage,);
              } else {
                return GridViewToShowLoading();
              }
            },
          ),
        ),
      ),
    );
  }
}








