import 'package:docdoc_app/Feature/booking/data/model/booking_model.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/custom_app_bar.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/gridview_to_shw_time.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/select_date.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/show_appointment_type.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/show_text_booking.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/enum.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/util/helper.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:docdoc_app/core/widget/custom_bottom.dart';
import 'package:flutter/material.dart';

class DetrmineDateBooking extends StatefulWidget {
  const DetrmineDateBooking({super.key, required this.doctorModel});
  final Doctor doctorModel;

  @override
  State<DetrmineDateBooking> createState() => _DetrmineDateBookingState();
}

class _DetrmineDateBookingState extends State<DetrmineDateBooking> {
  @override
  void initState() {
    init();
    super.initState();
  }

  void init() {
    getIt.registerLazySingleton<BookingModel>(
      () => BookingModel(
        doctorModel: widget.doctorModel,
        time: formatTime(widget.doctorModel.startTime),
        date: formatDate(DateTime.now()),
        appointmentType: AppointmentType.inPerson,
      ),
    );
  }

  @override
  void dispose() {
    getIt.unregister<BookingModel>();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 14,
              children: [
                ShowTextBooking(title: 'Select Date'),
                SelectDate(),
                ShowTextBooking(title: 'Available time'),
                GridViewToShowTime(
                  startTime: widget.doctorModel.startTime,
                  endTime: widget.doctorModel.endTime,
                ),
                ShowTextBooking(title: 'Appointment Type'),
                ShowAppointmentType(),
                CustomBottom(
                  title: 'Continue',

                  onTap: ()=>context.pushNamed(AppRoutName.confirmBookingScreen),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
