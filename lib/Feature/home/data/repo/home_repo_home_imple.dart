
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/Feature/home/data/model/home_screen_model.dart';
import 'package:docdoc_app/Feature/home/data/repo/home_Repo_home.dart';
import 'package:docdoc_app/core/data/remot_data/api_const.dart';
import 'package:docdoc_app/core/data/remot_data/api_service.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

class HomeRepoHomeImple implements HomeRepoHome {
  final ApiService apiService;

  HomeRepoHomeImple({required this.apiService});
  @override
  Future<Either<Failure, SpecializationsResponse>> getSpecialization() async {
    try {
      var response = await apiService.get(endpoint: ApiConst.home);
      return right(SpecializationsResponse.fromJson(response.data));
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

  @override
  Future<Either<Failure, List<Doctor>>> getAllDoctor() async {
    try {
      final response = await apiService.get(endpoint: ApiConst.doctor);

      final List<dynamic> data = response.data['data'];

      return Right(data.map((e) => Doctor.fromJson(e)).toList());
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
