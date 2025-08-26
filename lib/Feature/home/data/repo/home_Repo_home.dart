import 'package:dartz/dartz.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/Feature/home/data/model/home_screen_model.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';

abstract class HomeRepoHome {
  Future<Either<Failure,SpecializationsResponse>>getSpecialization();
  Future<Either<Failure,List<Doctor>>>getAllDoctor();
}