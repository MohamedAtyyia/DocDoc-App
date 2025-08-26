import 'package:docdoc_app/Feature/home/manager/home_screen_cubit/home_screen_cubit.dart';
import 'package:docdoc_app/Feature/home/screen/widget/show_bannar.dart';
import 'package:docdoc_app/Feature/home/screen/widget/show_category.dart';
import 'package:docdoc_app/Feature/home/screen/widget/show_text_to_see_alll.dart';
import 'package:docdoc_app/Feature/home/screen/widget/show_user_name.dart';
import 'package:docdoc_app/Feature/see_all_deoctor/screen/see_all_doctor.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomSliverToBoxAdapter extends StatelessWidget {
  const CustomSliverToBoxAdapter({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<HomeScreenCubit>();
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShowUserName(),
            ShowBanner(),
            ShowTextSeeAll(
              onTap: () => context.pushNamed(AppRoutName.allCategory),
              title: 'Doctor Speciality',
            ),
            ShowCategory(),
            ShowTextSeeAll(
              onTap: () {
                if (cubit.allDoctor.isNotEmpty) {
                  title = 'See All Doctors';
                  context.pushNamed(
                    AppRoutName.seeAllDoctorScreen,
                    arguments: cubit.allDoctor,
                  );
                }
              },
              title: 'Recommendation Doctor',
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
