import 'package:docdoc_app/Feature/auth/manager/authen_tication_cubit.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/custom_rich_text.dart';
import 'package:docdoc_app/core/data/remot_data/api_const.dart';
import 'package:docdoc_app/core/util/color.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/widget/custom_bottom.dart';
import 'package:docdoc_app/core/widget/flutter_toster.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomAappBarToRigister extends StatelessWidget {
  const BottomAappBarToRigister({
    super.key,
    required this.email,
    required this.password,
    required this.formState,
    required this.phone,
    required this.confirmPassword,
    required this.userName,
  });
  final TextEditingController email;
  final TextEditingController phone;
  final TextEditingController userName;

  final TextEditingController password;
  final TextEditingController confirmPassword;
  final GlobalKey<FormState> formState;
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 110,
      color: Colors.transparent,
      child: Column(
        children: [
          RichTextWidget(
            onTap: () => context.pop(),
            title: 'Already have an account yet?  ',
            subtitle: 'Sign In ',
          ),
          const SizedBox(height: 10),

          BlocListener<AuthenTicationCubit, AuthenTicationState>(
            listener: (context, state) {
              if (state is AuthenTicationIsLoading) {
                context.showProgress();
              } else if (state is AuthenTicationIsFaiulre) {
                stateIsFailure(context, state);
              } else if (state is AuthenTicationIsSuccess) {
                stateIsSuccess(context);
              }
            },
            child: CustomBottom(
              title: 'Create Account',
              onTap: () async {
                await onTao(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  void stateIsSuccess(BuildContext context) {
    context.dismissProgress();
    context.pop();
    showFlutterToster(
      msg: "Account created successfully ✅",
      backgroundColor: AppColor.lightGreen,
      context: context,
    );
  }

  void stateIsFailure(BuildContext context, AuthenTicationIsFaiulre state) {
    context.dismissProgress();
    if (context.read<AuthenTicationCubit>().validationModel == null) {
      showFlutterToster(
        msg: state.failure.message,
        backgroundColor: Colors.red,
        context: context,
      );
    }

    formState.currentState!.validate();
    context.read<AuthenTicationCubit>().validationModel = null;
  }

  Future<void> onTao(BuildContext context) async {
    if (formState.currentState!.validate()) {
      await context.read<AuthenTicationCubit>().auth(
        endpoint: ApiConst.rigister,
        data: {
          "name": userName.text,
          "email": email.text,
          "phone": phone.text,
          "gender": "0",
          "password": password.text,
          "password_confirmation": confirmPassword.text,
        },
      );
    }
  }
}
