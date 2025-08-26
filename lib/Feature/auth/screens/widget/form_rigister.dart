import 'package:docdoc_app/Feature/auth/manager/authen_tication_cubit.dart';
import 'package:docdoc_app/core/util/validation.dart';
import 'package:docdoc_app/core/widget/form/email_form.dart';
import 'package:docdoc_app/core/widget/form/password_form.dart';
import 'package:docdoc_app/core/widget/form/phone_form.dart';
import 'package:docdoc_app/core/widget/form/user_name_form.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FormRigister extends StatelessWidget {
  const FormRigister({
    super.key,
    required this.email,
    required this.phone,
    required this.password,
    required this.confirmPassword,
    required this.userName,
  });
  final TextEditingController userName;

  final TextEditingController email;
  final TextEditingController phone;
  final TextEditingController password;
  final TextEditingController confirmPassword;
  @override
  Widget build(BuildContext context) {
    var cubit = (context.read<AuthenTicationCubit>());
    return Column(
      spacing: 16,
      children: [
        UserNameForm(userName: userName),
        EmailForm(
          email: email,
          validator: (String? email) {
            if (cubit.validationModel?.email != null) {
              return cubit.validationModel!.email![0];
            }
            return ValidationForm.email(email);
          },
        ),
        PhoneForm(
          phone: phone,
          validator: (String? phone) {
            if (cubit.validationModel?.phone != null) {
              return cubit.validationModel!.phone![0];
            }
            return ValidationForm.phone(phone);
          },
        ),
        PasswordForm(
          controller: password,
          hint: 'Password',
          validator: (value) => ValidationForm.password(
            password: value,
            confirmPassword: confirmPassword.text,
          ),
        ),
        PasswordForm(
          controller: confirmPassword,
          hint: 'Confirm Password',
          validator: (value) => ValidationForm.password(
            password: value,
            confirmPassword: password.text,
          ),
        ),
      ],
    );
  }
}
