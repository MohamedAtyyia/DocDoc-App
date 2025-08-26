part of 'home_screen_cubit.dart';

@immutable
abstract class HomeScreenState {}

class HomeScreenInitial extends HomeScreenState {}


// specialization 
class SpecializationLoading extends HomeScreenState {}

class SpecializationSuccess extends HomeScreenState {

}

class SpecializationFailure extends HomeScreenState {
  final String errorMessage;

  SpecializationFailure({required this.errorMessage});
}



// doctor 

class GetAllDoctorLoading extends HomeScreenState {}

class GetAllDoctorFailure extends HomeScreenState {
  final String errorMessage;

  GetAllDoctorFailure({required this.errorMessage});
}

class GetAllDoctorSuccess extends HomeScreenState {
  // final List<Doctor> allDoctor;

  // GetAllDoctorSuccess({required this.allDoctor});
}
