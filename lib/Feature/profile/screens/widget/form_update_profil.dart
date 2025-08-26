import 'package:docdoc_app/Feature/profile/manager/user_cubit.dart';
import 'package:docdoc_app/core/util/validation.dart';
import 'package:docdoc_app/core/widget/form/email_form.dart';
import 'package:docdoc_app/core/widget/form/phone_form.dart';
import 'package:docdoc_app/core/widget/form/user_name_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FormUpdateProfile extends StatelessWidget {
  const FormUpdateProfile({
    super.key,
    required this.userName,
    required this.email,
    required this.phone,
  });
  final TextEditingController userName;
  final TextEditingController email;
  final TextEditingController phone;
  @override
  Widget build(BuildContext context) {
    var cubit = context.read<UserCubit>();
    return BlocConsumer<UserCubit, UserState>(
      buildWhen: (previous, current) =>
          current is GetUserIsLoading ||
          current is GetUserIsFailure ||
          current is GetUserIsSuccess ,
      listenWhen: (previous, current) =>
          current is GetUserIsLoading ||
          current is GetUserIsFailure ||
          current is GetUserIsSuccess ||
          current is UpdateUserIsSuccess,

      listener: (context, state) {
        if (state is GetUserIsSuccess || state is UpdateUserIsSuccess) {
          dismissAllToast();
          userName.text = cubit.usermodel?.name ?? "null";
          email.text = cubit.usermodel?.email ?? "null";
          phone.text = cubit.usermodel?.phone ?? "null";
        }
      },
      builder: (context, state) {
        return Skeletonizer(
          enabled: state is GetUserIsSuccess? false : true,
          child: Column(
            spacing: 16,
            children: [
              const SizedBox(),
              EmailForm(
                email: email,
                validator: (String? email) {
                  if (cubit.validationModel?.email != null) {
                    return cubit.validationModel?.email![0];
                  }
                  return ValidationForm.email(email);
                },
              ),

              UserNameForm(userName: userName),
              PhoneForm(
                phone: phone,
                validator: (phone) {
                  if (cubit.validationModel?.phone != null) {
                    return cubit.validationModel!.phone![0];
                  }
                  return ValidationForm.phone(phone);
                },
              ),
            ],
          ),
        );
      },
    );
  }

}
