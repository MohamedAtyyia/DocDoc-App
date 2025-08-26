import 'package:docdoc_app/core/util/validation.dart';
import 'package:docdoc_app/core/widget/form/custom_text_form_filed.dart';
import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class UserNameForm extends StatelessWidget {
  const UserNameForm({super.key, required this.userName});
  final TextEditingController userName;
  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      validator: ValidationForm.userNameValidator,
      onChanged: (value) {},
      controller: userName,
      hint: 'User name',
      prefixIcon: Icon(FontAwesomeIcons.user, size: 22),
    );
  }
}
