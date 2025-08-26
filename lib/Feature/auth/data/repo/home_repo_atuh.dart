import 'package:dartz/dartz.dart';
import 'package:docdoc_app/Feature/auth/data/model/auth_mode.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

abstract class HomeRepoAtuh {
  Future<Either<Failure,AuthModel>> authentication ({required String endpoint, required Map<String ,dynamic> data});
}