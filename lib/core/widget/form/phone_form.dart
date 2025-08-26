import 'package:docdoc_app/core/widget/form/custom_text_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class PhoneForm extends StatelessWidget {
  const PhoneForm({super.key, required this.phone, required this.validator});
  final TextEditingController phone;
   final String? Function(String?) validator;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      prefixIcon: Icon(Icons.phone, size: 26),
      keyboardType: TextInputType.number,
      validator: validator,
      onChanged: (value) => phone.text = value,
      controller: phone,
      hint: 'Phone',
    );
  }
}
