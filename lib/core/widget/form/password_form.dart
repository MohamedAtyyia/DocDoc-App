import 'package:docdoc_app/core/widget/form/custom_text_form_filed.dart';
import 'package:flutter/material.dart';

class PasswordForm extends StatefulWidget {
  const PasswordForm({
    super.key,
    required this.controller,
    required this.hint,
    required this.validator,
  });
  final TextEditingController controller;
  final String hint;
  final String? Function(String?) validator;

  @override
  State<PasswordForm> createState() => _PasswordFormState();
}

class _PasswordFormState extends State<PasswordForm> {
  bool obsecure = true;
  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      onChanged: (value)=>widget.controller.text = value,
      controller: widget.controller,
      prefixIcon: Icon(Icons.lock_open, size: 24),
      suffixIcon: InkWell(
        onTap: () {
          obsecure = !obsecure;
          setState(() {});
        },
        child: Icon(obsecure == true ? Icons.visibility_off : Icons.visibility, size: 24),
      ),
      obscureText: obsecure,
      maxLines: 1,
      validator: widget.validator,
      hint: widget.hint,
    );
  }
}
