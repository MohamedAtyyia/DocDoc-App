import 'package:dartz/dartz.dart';
import 'package:docdoc_app/Feature/booking/data/model/appointment_response.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

abstract class HomeRepoGetAllBooking {
  Future<Either<Failure,List<AppointmentResponse>>>getAllBooking();
}