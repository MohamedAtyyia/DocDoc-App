import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:docdoc_app/Feature/booking/data/model/appointment_response.dart';
import 'package:docdoc_app/Feature/booking/data/repo/home_repo_booking.dart';
import 'package:docdoc_app/core/data/remot_data/api_const.dart';
import 'package:docdoc_app/core/data/remot_data/api_service.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

class HomeRepoBookingImple implements HomeRepoBooking {
  final ApiService apiService;

  HomeRepoBookingImple({required this.apiService});
  @override
  Future<Either<Failure, AppointmentResponse>> booking({
    required String idDoctor,
    required String time,
  }) async {
    try {
      var response = await apiService.post(
        endpoint: ApiConst.booking,
        data: {"doctor_id": idDoctor, "start_time": time, "notes": ""},
      );
      return right(AppointmentResponse.fromJson(response.data['data']));
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDiorError(e));
      } else {
        return left(
          ServerFailure(message: 'Opps There was an Error, Please try again'),
        );
      }
    }
  }
}
