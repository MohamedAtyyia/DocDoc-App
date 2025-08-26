import 'package:bloc/bloc.dart';
import 'package:docdoc_app/Feature/auth/data/model/validation_mode.dart';
import 'package:docdoc_app/Feature/profile/data/model/user_model.dart';
import 'package:docdoc_app/Feature/profile/data/repo/home_repo_imple_get_user.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit(this.homeRepoImpleGetUser) : super(UserInitial());

  final HomeRepoImpleGetUser homeRepoImpleGetUser;
  UserModel? usermodel;
  ValidationModel? validationModel;
  Future<void> getUser() async {
    emit(GetUserIsLoading());

    var result = await homeRepoImpleGetUser.getUser();
    result.fold((l) => emit(GetUserIsFailure(message: l.message)), (r) {
      usermodel = r;
      emit(GetUserIsSuccess());
    });
  }

  Future<void> updaetUser({
    required String email,
    required String userName,
    required String phone,
  }) async {
    emit(UpdateUserIsLoading());
    var result = await homeRepoImpleGetUser.updateUser(
      email: email,
      phone: phone,
      userName: userName,
    );
    result.fold(
      (l) {
        validationModel = l.validationModel;

        emit(UpdateUserIsFailure(message: l.message));
      },
      (r) {
        usermodel = r;
        emit(UpdateUserIsSuccess());
      },
    );
  }

  Future<void> logout() async {
    emit(LogoutIsLoading());
    var result = await homeRepoImpleGetUser.logout();
    result.fold(
      (l) => emit(LogoutIsFailure(errorMessage: l.message)),
      (r) => emit(LogoutIsSuccess()),
    );
  }
}
