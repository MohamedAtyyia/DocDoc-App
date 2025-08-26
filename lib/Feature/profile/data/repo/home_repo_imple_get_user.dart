import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:docdoc_app/Feature/profile/data/model/user_model.dart';
import 'package:docdoc_app/Feature/profile/data/repo/home_repo_get_user.dart';
import 'package:docdoc_app/core/data/remot_data/api_const.dart';
import 'package:docdoc_app/core/data/remot_data/api_service.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

class HomeRepoImpleGetUser implements HomeRepoGetUser {
  final ApiService apiService;

  HomeRepoImpleGetUser({required this.apiService});
  @override
  Future<Either<Failure, UserModel>> getUser() async {
    try {
      var responos = await apiService.get(endpoint: ApiConst.getUser);
      return right(UserModel.fromJson(responos.data['data'][0]));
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
  Future<Either<Failure, UserModel>> updateUser({
    required String email,
    required String phone,
    required String userName,
  }) async {
    try {
      var response = await apiService.post(
        endpoint: ApiConst.updateUsser,
        data: {"name": userName, "email": email, "phone": phone, "gender": "0"},
      );
      return right(UserModel.fromJson(response.data['data']));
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
  Future<Either<Failure, Response>> logout() async {
    try {
      return right(await apiService.post(endpoint: ApiConst.logout));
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
