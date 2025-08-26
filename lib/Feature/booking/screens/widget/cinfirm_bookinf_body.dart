import 'package:docdoc_app/Feature/booking/data/model/booking_model.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/show_date_and_time.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/show_payment_logo.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/show_text_booking.dart';
import 'package:docdoc_app/Feature/home/screen/widget/item_doctor.dart';
import 'package:docdoc_app/core/util/assets.dart';
import 'package:docdoc_app/core/util/helper.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:flutter/material.dart';

class ConfirmBookingBody extends StatelessWidget {
  const ConfirmBookingBody({super.key});

  @override
  Widget build(BuildContext context) {
    var bookingModel = getIt.get<BookingModel>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView(
        children: [
          Column(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShowTextBooking(title: 'Booking Information'),
              ShowAppointmentDetails(
                image: Assets.calender,
                title: 'Date & Time',
                subTitle:
                    ' ${getDayNameEnglish(DateTime.parse(bookingModel.date))}, ${bookingModel.date} \n  ${bookingModel.time}',
                color: Color(0xffEAF2FF),
              ),
              ShowAppointmentDetails(
                color: Color(0xffE9FAEF),
                image: Assets.list,
                title: 'Appointment Type',
                subTitle: detrminAppointment(bookingModel.appointmentType),
              ),
              ShowTextBooking(title: 'Doctor Information'),
              ShowItemDoctor(doctorModel: bookingModel.doctorModel),
              ShowTextBooking(title: 'Payment Information'),
              ShowLogoPayment(),
            ],
          ),
        ],
      ),
    );
  }
}
