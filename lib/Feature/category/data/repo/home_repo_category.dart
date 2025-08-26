import 'package:dartz/dartz.dart';
import 'package:docdoc_app/Feature/home/data/model/specializat_data.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

abstract class HomeRepoCategory {
  Future<Either<Failure,List<SpecializationData>>>getAllCategory();
}
