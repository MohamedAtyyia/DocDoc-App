import 'package:docdoc_app/Feature/auth/screens/widget/atuh_with_social.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/form_login.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/show_logo_and_text.dart';
import 'package:docdoc_app/core/util/app_const.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/material.dart';

class LoginScreenBody extends StatelessWidget {
  const LoginScreenBody({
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
    return Form(
      key: formState,

      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConst.paddingHorizntel,
        ),
        child: ListView(
          children: [
            SizedBox(height: context.height * .1),
            ShowLogogAndText(
              title: 'Welcome Back',
              subtitle:
                  'We\'re excited to have you back, can\'t wait to see what you\'ve been up to since you last logged in.',
            ),
            FormLogin(email: email, password: password),
            AuthWithSocial(title: 'Or Login with'),
          ],
        ),
      ),
    );
  }
}
