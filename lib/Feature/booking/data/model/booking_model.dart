
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/core/util/enum.dart';

class BookingModel {
   Doctor  doctorModel;
   String date;
   String time;
   AppointmentType appointmentType;

  BookingModel({
     required this.doctorModel,
     required this.date,
     required this.time,
     required this.appointmentType,
  });
}

