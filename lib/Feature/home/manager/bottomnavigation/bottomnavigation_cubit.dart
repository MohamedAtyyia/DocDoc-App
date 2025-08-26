import 'package:bloc/bloc.dart';
import 'package:docdoc_app/Feature/home/screen/widget/home_Screen.dart';
import 'package:docdoc_app/Feature/my_appointment/screens/my_appointment_Screen.dart';
import 'package:docdoc_app/Feature/profile/screens/edit_profile.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

part 'bottomnavigation_state.dart';

class BottomnavigationCubit extends Cubit<BottomnavigationState> {
  BottomnavigationCubit() : super(BottomnavigationInitial());

  List<Widget> screens = [
    HomeScreen(),
    MyAppointmentScreen(),
    EditProfileScreen(),
  ];
  int currentIndex = 0;

  void changeScreen(int currentIndex) {
    if (this.currentIndex != currentIndex) {
      emit(ChangeState());
      this.currentIndex = currentIndex;
      emit(ChangeScreen());
    }
  }
}
