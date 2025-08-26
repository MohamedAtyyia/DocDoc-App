import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:animated_button/animated_button.dart';
import 'package:docdoc_app/Feature/profile/manager/user_cubit.dart';
import 'package:docdoc_app/core/data/local_data/flutter_secure_storafe.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/color.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/widget/flutter_toster.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

class BottomLogOut extends StatelessWidget {
  const BottomLogOut({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<UserCubit>();

    return BlocListener<UserCubit, UserState>(
      listener: (context, state) async {
        if (state is LogoutIsFailure) {
          showFlutterToster(
            msg: state.errorMessage,
            backgroundColor: Colors.red,
            context: context,
            position: StyledToastPosition.top,
          );
        } else if (state is LogoutIsSuccess) {
          await LocalUserData.deletData();
          if (!context.mounted) return;
          context.pushNamedAndRemoveUntil(AppRoutName.loginScreen);
        }
      },
      child: Center(
        child: AnimatedButton(
          color: AppColor.primary,
          onPressed: () async {
            final result = await showOkCancelAlertDialog(
              context: context,
              title: "Log out",
              message: "Are you sure you want to log out?",
              okLabel: "Yes",
              cancelLabel: "No",
              style: AdaptiveStyle.iOS,
            );

            if (result == OkCancelResult.ok) {
              await cubit.logout();
            }
          },
          enabled: true,
          shadowDegree: ShadowDegree.dark,
          child: const Text(
            'Log out ',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
