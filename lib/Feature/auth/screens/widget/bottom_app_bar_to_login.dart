import 'package:docdoc_app/Feature/auth/manager/authen_tication_cubit.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/custom_rich_text.dart';
import 'package:docdoc_app/core/data/remot_data/api_const.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/widget/custom_bottom.dart';
import 'package:docdoc_app/core/widget/flutter_toster.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomAappBarToLogin extends StatelessWidget {
  const BottomAappBarToLogin({
    super.key,
    required this.email,
    required this.password,
    required this.formState,
  });
  final TextEditingController email;
  final TextEditingController password;
  final GlobalKey<FormState> formState;
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 110,
      color: Colors.transparent,
      child: Column(
        children: [
          RichTextWidget(
            onTap: () => context.pushNamed(AppRoutName.rigisterScreen),

            title: 'Don’t have an account?  ',
            subtitle: 'Sign Up ',
          ),
          const SizedBox(height: 10),

          BlocListener<AuthenTicationCubit, AuthenTicationState>(
            listener: (context, state) {
              if (state is AuthenTicationIsLoading) {
                context.showProgress();
              } else if (state is AuthenTicationIsFaiulre) {
                stateIsFaiuler(context, state);
              } else if (state is AuthenTicationIsSuccess) {
                stateIsSuccess(context);
              }
            },
            child: CustomBottom(
              title: 'Login',
              onTap: () async {
                await onTap(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> onTap(BuildContext context) async {
    if (formState.currentState!.validate()) {
      context.read<AuthenTicationCubit>().auth(
        endpoint: ApiConst.login,
        isLogin: true,
        data: {"email": email.text, "password": password.text},
      );
    }
  }

  void stateIsSuccess(BuildContext context) {
    context.dismissProgress();
    showFlutterToster(
      msg: "Login successful ✅",
      backgroundColor: Color(0xFF81C784),
      context: context,
    );
    context.pushNamedAndRemoveUntil(AppRoutName.mainScreen);
  }

  void stateIsFaiuler(BuildContext context, AuthenTicationIsFaiulre state) {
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
}
