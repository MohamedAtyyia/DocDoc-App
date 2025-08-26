import 'package:docdoc_app/Feature/booking/screens/widget/custom_app_bar.dart';
import 'package:docdoc_app/Feature/home/screen/widget/item_doctor.dart';
import 'package:docdoc_app/Feature/search/data/repo/home_repo_search_imple.dart';
import 'package:docdoc_app/Feature/search/manager/search_bloc.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:docdoc_app/core/widget/form/search_Form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchBloc(getIt.get<HomeRepoSearchImple>()),
      child: Scaffold(
        appBar: CustomAppBar(title: 'Search'),
        body: Column(
          children: [
            SearchForm(),
            BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                if (state is SearchIsSuccess) {
                  return Expanded(
                    child: ListView.builder(
                      physics: BouncingScrollPhysics(),
                      itemCount: state.allDoctor.length,
                      itemBuilder: (context, index) => ShowItemDoctor(
                        doctorModel: state.allDoctor[index],
                        onTap: () => context.pushNamed(
                          AppRoutName.detailsDoctorScreen,
                          arguments: state.allDoctor[index],
                        ),
                      ),
                    ),
                  );
                } else if (state is SearchIsLoading ||
                    state is SearchIsFailure) {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: 6,
                      itemBuilder: (context, index) =>
                          Skeletonizer(enabled: true, child: ShowItemDoctor()),
                    ),
                  );
                }
                return SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
