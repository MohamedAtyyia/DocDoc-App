import 'package:docdoc_app/Feature/search/manager/search_bloc.dart';
import 'package:docdoc_app/core/widget/form/custom_text_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SearchForm extends StatefulWidget {
  const SearchForm({super.key});

  @override
  State<SearchForm> createState() => _SearchFormState();
}

class _SearchFormState extends State<SearchForm> {
  late TextEditingController controller;
  @override
  void initState() {
    controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: CustomTextFormField(
        onChanged: (value) {
          context.read<SearchBloc>().add(SearchTextChanged(query: value));
        },
        controller: controller,
        hint: 'Search',
        prefixIcon: Icon(
          FontAwesomeIcons.magnifyingGlass,
          size: 25,
          color: Color(0xffC2C2C2),
        ),
      ),
    );
  }
}
