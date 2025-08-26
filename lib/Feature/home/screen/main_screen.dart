import 'package:docdoc_app/Feature/home/data/repo/home_repo_home_imple.dart';
import 'package:docdoc_app/Feature/home/manager/bottomnavigation/bottomnavigation_cubit.dart';
import 'package:docdoc_app/Feature/home/manager/home_screen_cubit/home_screen_cubit.dart';
import 'package:docdoc_app/Feature/home/screen/widget/bottom_navigation_bar_widget.dart';
import 'package:docdoc_app/Feature/my_appointment/data/repo/home_repo_all_booking_imple.dart';
import 'package:docdoc_app/Feature/my_appointment/manager/getallappointment_cubit.dart';
import 'package:docdoc_app/Feature/profile/data/repo/home_repo_imple_get_user.dart';
import 'package:docdoc_app/Feature/profile/manager/user_cubit.dart';
import 'package:docdoc_app/core/util/color.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';


class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => BottomnavigationCubit()),
        BlocProvider(
          create: (context) => HomeScreenCubit(getIt.get<HomeRepoHomeImple>())
            ..getSpecialization()
            ..getAllDoctor(),
        ),
        BlocProvider(
          create: (context) =>
              GetallappointmentCubit(getIt.get<HomeRepoGetAllBookingImple>())
                ..getAllAppointment(),
        ),
        BlocProvider(
          create: (context) =>
              UserCubit(getIt.get<HomeRepoImpleGetUser>())..getUser(),
        ),
      ],
      child: BlocBuilder<BottomnavigationCubit, BottomnavigationState>(
        builder: (context, state) {
          final cubit = context.read<BottomnavigationCubit>();

          return ProgressHUD(
            child: Scaffold(
              resizeToAvoidBottomInset: false,
              backgroundColor:
                  cubit.currentIndex == 2 ? AppColor.primary : Colors.white,
              bottomNavigationBar: const BottomNavigationBarWidget(),
              
              body: IndexedStack(
                index: cubit.currentIndex,
                children: cubit.screens,
              ),
            ),
          );
        },
      ),
    );
  }
}
