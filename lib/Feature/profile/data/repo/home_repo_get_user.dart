import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:docdoc_app/Feature/profile/data/model/user_model.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

abstract class HomeRepoGetUser {
  Future<Either<Failure, UserModel>> getUser();
  Future<Either<Failure, UserModel>> updateUser({
    required String email,
    required String phone,
    required String userName,
  });
  Future<Either<Failure, Response>> logout();
}
