import 'package:docdoc_app/Feature/booking/data/model/booking_model.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/custom_app_bar.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/show_date_and_time.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/show_text_booking.dart';
import 'package:docdoc_app/Feature/home/screen/widget/item_doctor.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/app_const.dart';
import 'package:docdoc_app/core/util/assets.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/util/helper.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:docdoc_app/core/widget/custom_bottom.dart';
import 'package:flutter/material.dart';

class BookingScuccessScreen extends StatelessWidget {
  const BookingScuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.pushNamedAndRemoveUntil(AppRoutName.mainScreen);
        getIt.unregister<BookingModel>();
        return false;
      },
      child: Scaffold(
        appBar: CustomAppBar(),
        body: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConst.paddingHorizntel,
          ),
          child: ListView(
            children: [
              Column(
                spacing: 16,
                children: [
                  const SizedBox(height: 16),
                  Image.asset(Assets.success, width: 150),
                  const SizedBox(height: 2),
                  Text(
                    'Booking success',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ShowTextBooking(title: 'Booking Information'),
                  ),
                  ShowAppointmentDetails(
                    image: Assets.calender,
                    title: 'Date & Time',
                    subTitle:
                        ' ${getIt.get<BookingModel>().date} ,${getIt.get<BookingModel>().time}',
                    color: Color(0xffEAF2FF),
                  ),

                  ShowAppointmentDetails(
                    color: Color(0xffE9FAEF),
                    image: Assets.list,
                    title: 'Appointment Type',
                    subTitle: detrminAppointment(
                      getIt.get<BookingModel>().appointmentType,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ShowItemDoctor(
                    doctorModel: getIt.get<BookingModel>().doctorModel,
                  ),

                  CustomBottom(
                    title: 'Done',
                    onTap: () {
                      context.pushNamedAndRemoveUntil(AppRoutName.mainScreen);
                      getIt.unregister<BookingModel>();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
