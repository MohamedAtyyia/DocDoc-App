import 'package:dartz/dartz.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

abstract class HomerepoSearch {
  Future<Either<Failure,List<Doctor>>>searchOfDoctor({required String title});
}