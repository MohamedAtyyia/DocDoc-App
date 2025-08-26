import 'package:dartz/dartz.dart';
import 'package:docdoc_app/Feature/booking/data/model/appointment_response.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

abstract class HomeRepoBooking {
  Future<Either<Failure,AppointmentResponse>>booking({required String idDoctor, required String time});
}