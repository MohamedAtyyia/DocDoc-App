import 'package:docdoc_app/Feature/auth/screens/widget/atuh_with_social.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/form_rigister.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/show_logo_and_text.dart';
import 'package:docdoc_app/core/util/app_const.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/material.dart';

class RigisterScreenBody extends StatelessWidget {
  const RigisterScreenBody({
    super.key,
    required this.email,
    required this.phone,
    required this.password,
    required this.confirmPassword,
    required this.formState, required this.userName,
  });
  final TextEditingController email;
  final TextEditingController phone;
    final TextEditingController userName;


  final TextEditingController password;
  final TextEditingController confirmPassword;
  final GlobalKey formState;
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
              title: 'Create Account',
              subtitle:
                  'Sign up now and start exploring all that our app has to offer. We\'re excited to welcome you to our community!',
            ),

            FormRigister(
              userName: userName,
              email: email,
              phone: phone,
              password: password,
              confirmPassword: confirmPassword,
            ),
            AuthWithSocial(title: 'Or sign in with'),
          ],
        ),
      ),
    );
  }
}
