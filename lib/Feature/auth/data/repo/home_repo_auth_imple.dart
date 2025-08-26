import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:docdoc_app/Feature/auth/data/model/auth_mode.dart';
import 'package:docdoc_app/Feature/auth/data/repo/home_repo_atuh.dart';
import 'package:docdoc_app/core/data/remot_data/api_service.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

class HomeRepoAuthImple implements HomeRepoAtuh {
  final ApiService apiService;

  HomeRepoAuthImple({required this.apiService});
  @override
  Future<Either<Failure, AuthModel>> authentication({
    required String endpoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response response = await apiService.post(endpoint: endpoint, data: data);
      return right(AuthModel.fromJson(response.data['data']));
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
