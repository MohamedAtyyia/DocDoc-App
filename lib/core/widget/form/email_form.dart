import 'package:docdoc_app/core/util/color.dart';
import 'package:docdoc_app/core/widget/form/custom_text_form_filed.dart';
import 'package:flutter/material.dart';

class EmailForm extends StatelessWidget {
  const EmailForm({super.key, required this.email,required this.validator});
  final TextEditingController email;
  final String? Function(String?) validator ;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      prefixIcon: Icon(Icons.email_outlined,size: 22),
      validator: validator,
      focusedBorder: AppColor.primary,
      onChanged: (value)=>email.text = value,
      controller: email,
      hint: 'Email',
    );
  }
}
