import 'package:docdoc_app/Feature/booking/data/repo/home_repo_booking_imple.dart';
import 'package:docdoc_app/Feature/booking/manager/booking_cubit.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/cinfirm_bookinf_body.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/cusotm_pobscop.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/custom_app_bar.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/payment_information.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class ConfirmBookingScreen extends StatelessWidget {
  const ConfirmBookingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookingCubit(getIt.get<HomeRepoBookingImple>()),
      child: ProgressHUD(
        child: CustomPopScop(
          child: Scaffold(
            appBar: CustomAppBar(),
            bottomSheet: PaymentInformationWidget(),
            body: ConfirmBookingBody(),
          ),
        ),
      ),
    );
  }
}

