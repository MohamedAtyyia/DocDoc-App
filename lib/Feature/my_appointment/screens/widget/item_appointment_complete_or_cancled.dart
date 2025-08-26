import 'package:docdoc_app/Feature/booking/data/model/appointment_response.dart';
import 'package:docdoc_app/Feature/home/screen/widget/item_doctor.dart';
import 'package:docdoc_app/Feature/my_appointment/screens/widget/show_appointment_Date.dart';
import 'package:flutter/material.dart';

class ItemAppointment extends StatelessWidget {
  const ItemAppointment({super.key, this.appointmentmodel});
  final AppointmentResponse? appointmentmodel;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Appointment done',
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: Color(0xff22C55E),
          ),
        ),
        ShowAppointmentDate(startTime:appointmentmodel?.appointmentTime  ,endTime: appointmentmodel?.appointmentEndTime,),
        ShowItemDoctor(doctorModel: appointmentmodel?.doctor ),
        Divider(thickness: 1),
      ],
    );
  }
}
