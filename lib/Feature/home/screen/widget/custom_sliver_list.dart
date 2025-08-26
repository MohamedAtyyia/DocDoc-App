import 'package:docdoc_app/Feature/category/screens/widget/show_error_message.dart';
import 'package:docdoc_app/Feature/home/manager/home_screen_cubit/home_screen_cubit.dart';
import 'package:docdoc_app/Feature/home/screen/widget/item_doctor.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomSliverList extends StatelessWidget {
  const CustomSliverList({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<HomeScreenCubit>();

    return
    
    
    
    
     BlocBuilder<HomeScreenCubit, HomeScreenState>(
      buildWhen: (previous, current) =>
          current is GetAllDoctorLoading ||
          current is GetAllDoctorFailure ||
          current is GetAllDoctorSuccess,
      builder: (context, state) {
        if (state is GetAllDoctorLoading || state is GetAllDoctorSuccess) {
          return SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Skeletonizer(
                  enabled: 
                  state is GetAllDoctorSuccess ? false : true,
                  child: ShowItemDoctor(
                    doctorModel:  state is GetAllDoctorSuccess ? cubit.allDoctor[index] : null,
                    onTap: () =>
                        context.pushNamed(AppRoutName.detailsDoctorScreen,arguments: cubit.allDoctor[index] ),
                  ),
                );
              },
              childCount: cubit.allDoctor.isEmpty
                  ? 12
                  : (cubit.allDoctor.length / 4).ceil(),
            ),
          );
        } else if (state is GetAllDoctorFailure) {
          return SliverToBoxAdapter(child: ShowErorrMessage(errorMessage: state.errorMessage));
        }
        return SliverToBoxAdapter(child: SizedBox());
      },
    );
  }
}
