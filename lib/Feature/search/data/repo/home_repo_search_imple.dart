import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/Feature/search/data/repo/home_repo_search.dart';
import 'package:docdoc_app/core/data/remot_data/api_const.dart';
import 'package:docdoc_app/core/data/remot_data/api_service.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

class HomeRepoSearchImple implements HomerepoSearch {
  final ApiService apiService;

  HomeRepoSearchImple({required this.apiService});
  @override
  Future<Either<Failure, List<Doctor>>> searchOfDoctor({
    required String title,
  }) async {
    try {
      var response = await apiService.get(
        endpoint: ApiConst.search,
        queryParameters: {"name": title},
      );
      List<dynamic> listofdoctor = response.data['data'];
      return right(listofdoctor.map((e) => Doctor.fromJson(e)).toList());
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
