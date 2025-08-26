import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:docdoc_app/Feature/booking/data/model/appointment_response.dart';
import 'package:docdoc_app/Feature/my_appointment/data/repo/home_repo_all_booking.dart';
import 'package:docdoc_app/core/data/remot_data/api_const.dart';
import 'package:docdoc_app/core/data/remot_data/api_service.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

class HomeRepoGetAllBookingImple implements HomeRepoGetAllBooking {
  final ApiService apiService;

  HomeRepoGetAllBookingImple({required this.apiService});
  @override
  Future<Either<Failure, List<AppointmentResponse>>> getAllBooking() async {
    try {
      var response = await apiService.get(endpoint: ApiConst.allBooking);
      List<dynamic> data = response.data['data'];
      return right(
        data
            .map((e) => AppointmentResponse.fromJson(e))
            .toList()
            .reversed
            .toList(),
      );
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
