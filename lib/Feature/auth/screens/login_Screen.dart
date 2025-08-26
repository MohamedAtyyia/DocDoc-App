import 'package:docdoc_app/Feature/auth/data/repo/home_repo_auth_imple.dart';
import 'package:docdoc_app/Feature/auth/manager/authen_tication_cubit.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/bottom_app_bar_to_login.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/login_Screen_body.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController email;
  late TextEditingController password;
  late GlobalKey<FormState> formState;
  @override
  void initState() {
    email = TextEditingController();
    password = TextEditingController();
    formState = GlobalKey();
    super.initState();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthenTicationCubit(getIt.get<HomeRepoAuthImple>()),
      child: ProgressHUD(
        child: Scaffold(
          bottomNavigationBar: BottomAappBarToLogin(
            email: email,
            password: password,
            formState: formState,
          ),
          body: LoginScreenBody(
            email: email,
            password: password,
            formState: formState,
          ),
        ),
      ),
    );
  }
}
