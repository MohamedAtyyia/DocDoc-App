import 'package:docdoc_app/Feature/profile/manager/user_cubit.dart';
import 'package:docdoc_app/core/data/local_data/flutter_secure_storafe.dart';
import 'package:docdoc_app/core/util/color.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/widget/custom_bottom.dart';
import 'package:docdoc_app/core/widget/flutter_toster.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

class BottomUpdateProfile extends StatelessWidget {
  const BottomUpdateProfile({
    super.key,
    required this.userName,
    required this.email,
    required this.phone,
    required this.formState,
  });
  final TextEditingController userName;
  final TextEditingController email;
  final TextEditingController phone;
  final GlobalKey<FormState> formState;
  @override
  Widget build(BuildContext context) {
    var cubit = context.read<UserCubit>();
    return BlocListener<UserCubit, UserState>(
      listenWhen: (previous, current) =>
          current is UpdateUserIsLoading ||
          current is UpdateUserIsFailure ||
          current is UpdateUserIsSuccess,
      listener: (context, state) {
        if (state is UpdateUserIsLoading) {
          context.showProgress();
        } else if (state is UpdateUserIsFailure) {
          stateIsFailure(cubit, context, state.message);
        } else if (state is UpdateUserIsSuccess) {
          LocalUserData.userNameNotifier.value = cubit.usermodel!.name;
          showflutterTosterAnddimissedProgress(
            color: AppColor.lightGreen,
            context: context,
            msg: 'Profile updated.  ✅',
          );
        }
      },
      child:
       CustomBottom(
        title: 'Update',
        onTap: () async {
          await onTap(cubit);
        },
      ),
   
    );
  }

  void stateIsFailure(UserCubit cubit, BuildContext context, String msg) {
    if (cubit.validationModel != null) {
      formState.currentState!.validate();
      cubit.validationModel = null;
      context.dismissProgress();
    } else {
      showflutterTosterAnddimissedProgress(
        color: Colors.red,
        context: context,
        msg: msg,
      );
    }
  }

  Future onTap(UserCubit cubit) async {
    if (cubit.usermodel != null) {
      if (userName.text != cubit.usermodel!.name ||
          email.text != cubit.usermodel!.email ||
          phone.text != cubit.usermodel!.phone) {
        if (formState.currentState!.validate()) {
          await cubit.updaetUser(
            email: email.text,
            userName: userName.text,
            phone: phone.text,
          );
        }
      }
    }
  }

  void showflutterTosterAnddimissedProgress({
    required String msg,
    required Color color,
    required BuildContext context,
  }) {
    showFlutterToster(
      msg: msg,
      backgroundColor: color,
      context: context,
      position: StyledToastPosition.top,
    );
    context.dismissProgress();
  }
}
