import 'package:docdoc_app/Feature/auth/manager/authen_tication_cubit.dart';
import 'package:docdoc_app/core/util/validation.dart';
import 'package:docdoc_app/core/widget/form/email_form.dart';
import 'package:docdoc_app/core/widget/form/password_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FormLogin extends StatelessWidget {
  const FormLogin({super.key, required this.email, required this.password});
  final TextEditingController email;
  final TextEditingController password;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        EmailForm(email: email,validator: (String? email){
            if(context.read<AuthenTicationCubit>().validationModel?.email !=null){
              return context.read<AuthenTicationCubit>().validationModel?.email![0];
            }
            return ValidationForm.email(email);
        },),
        PasswordForm(controller: password,hint: 'Password',validator: (value)=>ValidationForm.password(password: password.text)),
      ],
    );
  }
}
