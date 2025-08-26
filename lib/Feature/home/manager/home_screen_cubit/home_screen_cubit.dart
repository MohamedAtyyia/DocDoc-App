import 'package:bloc/bloc.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/Feature/home/data/model/home_screen_model.dart';
import 'package:docdoc_app/Feature/home/data/repo/home_repo_home_imple.dart';
import 'package:meta/meta.dart';

part 'home_screen_state.dart';

class HomeScreenCubit extends Cubit<HomeScreenState> {
  HomeScreenCubit(this.homeRepoHomeImple) : super(HomeScreenInitial());
  final HomeRepoHomeImple homeRepoHomeImple;
  SpecializationsResponse? specializationsResponse;
  List<Doctor> allDoctor = [];
  Future<void> getSpecialization() async {
    emit(SpecializationLoading());
    var result = await homeRepoHomeImple.getSpecialization();
    Future.delayed(Duration(seconds: 1), () {
      result.fold((l) => emit(SpecializationFailure(errorMessage: l.message)), (
        r,
      ) {
        specializationsResponse = r;
        emit(SpecializationSuccess());
      });
    });
  }


    Future<void> getAllDoctor() async {
    emit(GetAllDoctorLoading());
    var result = await homeRepoHomeImple.getAllDoctor();
    Future.delayed(Duration(seconds: 1), () {
      result.fold((l) => emit(GetAllDoctorFailure(errorMessage: l.message)), (
        r,
      ) {
        allDoctor = r;
        emit(GetAllDoctorSuccess());
      });
    });
  }
}
