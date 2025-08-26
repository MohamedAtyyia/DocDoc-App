import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:docdoc_app/Feature/category/data/repo/home_repo_category.dart';
import 'package:docdoc_app/Feature/home/data/model/specializat_data.dart';
import 'package:docdoc_app/core/data/remot_data/api_const.dart';
import 'package:docdoc_app/core/data/remot_data/api_service.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

class HomeRepoCategoryImple implements HomeRepoCategory {
  final ApiService apiService;

  HomeRepoCategoryImple({required this.apiService});

  @override
  Future<Either<Failure, List<SpecializationData>>> getAllCategory() async {
    try {
      var response = await apiService.get(endpoint: ApiConst.allCategory);
      List<dynamic> data = response.data['data'];
      return right(data.map((e) => SpecializationData.fromJson(e)).toList());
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
