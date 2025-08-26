import 'package:docdoc_app/Feature/profile/screens/widget/bottom_log_out.dart';
import 'package:docdoc_app/Feature/profile/screens/widget/bottom_update_profile.dart';
import 'package:docdoc_app/Feature/profile/screens/widget/form_update_profil.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/material.dart';

class ListViewToShowFormUpdateAndBottoms extends StatelessWidget {
  const ListViewToShowFormUpdateAndBottoms({super.key, required this.userName, required this.email, required this.phone, required this.formState});
  final TextEditingController userName;
  final TextEditingController email;
  final TextEditingController phone;
  final GlobalKey<FormState> formState;
  @override
  Widget build(BuildContext context) {

    return ListView(
      children: [
        const SizedBox(height: 70),
        FormUpdateProfile(email: email, userName: userName, phone: phone),

        SizedBox(height: context.height * .2),
        BottomUpdateProfile(
          userName: userName,
          email: email,
          phone: phone,
          formState: formState,
        ),
        const SizedBox(height: 16),
        BottomLogOut(),
      ],
    );
  }
}
