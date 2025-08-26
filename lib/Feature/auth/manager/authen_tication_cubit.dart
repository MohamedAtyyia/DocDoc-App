import 'package:bloc/bloc.dart';
import 'package:docdoc_app/Feature/auth/data/model/auth_mode.dart';
import 'package:docdoc_app/Feature/auth/data/model/validation_mode.dart';
import 'package:docdoc_app/Feature/auth/data/repo/home_repo_auth_imple.dart';
import 'package:docdoc_app/core/data/local_data/flutter_secure_storafe.dart';
import 'package:docdoc_app/core/data/remot_data/dio_error.dart';
import 'package:meta/meta.dart';

part 'authen_tication_state.dart';

class AuthenTicationCubit extends Cubit<AuthenTicationState> {
  AuthenTicationCubit(this.homeRepoAuthImple) : super(AuthenTicationInitial());
  final HomeRepoAuthImple homeRepoAuthImple;

  ValidationModel? validationModel;

  Future<void> auth({
    required String endpoint,
    required Map<String, dynamic> data,
    // to cashing user data when loggin
    bool isLogin = false,
  }) async {
    emit(AuthenTicationIsLoading());
    var result = await homeRepoAuthImple.authentication(
      endpoint: endpoint,
      data: data,
    );
    result.fold(
      (l) {
        validationModel = l.validationModel;
        emit(AuthenTicationIsFaiulre(failure: l));
      },
      (r) async {
        if (isLogin) {
          try {
            await LocalUserData.cahsingData(
              token: r.token,
              userName: r.userName,
            );
            await LocalUserData.getData();
          } catch (e) {
            emit(
              AuthenTicationIsFaiulre(
                failure: ServerFailure(
                  message: 'There was an error , please try again',
                ),
              ),
            );
          }
        }
        emit(AuthenTicationIsSuccess(authModel: r));
      },
    );
  }

  // Future<void> cahsingData({
  //   required String token,
  //   required String userName,
  // }) async {
  //   await FlutterSecureStorageService.cahsingData(
  //     key: AppConst.token,
  //     value: token,
  //   );
  //   await FlutterSecureStorageService.cahsingData(
  //     key: AppConst.userName,
  //     value: userName,
  //   );
  //  await  LocalUserData.getData();

  // }
}
