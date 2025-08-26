import 'package:docdoc_app/Feature/auth/data/repo/home_repo_auth_imple.dart';
import 'package:docdoc_app/Feature/auth/manager/authen_tication_cubit.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/bottom_app_ba_to_rigister.dart';
import 'package:docdoc_app/Feature/auth/screens/widget/rigister_Screen_body.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class RigisterScreen extends StatefulWidget {
  const RigisterScreen({super.key});

  @override
  State<RigisterScreen> createState() => _RigisterScreenState();
}

class _RigisterScreenState extends State<RigisterScreen> {
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;
  late TextEditingController confirmPassword;
  late TextEditingController userName;
  late GlobalKey<FormState> formState;
  @override
  void initState() {
    email = TextEditingController();
    phone = TextEditingController();
    password = TextEditingController();
    confirmPassword = TextEditingController();
    userName = TextEditingController();
    formState = GlobalKey();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthenTicationCubit(getIt.get<HomeRepoAuthImple>()),
      child: ProgressHUD(
        child: Scaffold(
          bottomNavigationBar: BottomAappBarToRigister(
            userName: userName,
            email: email,
            password: password,
            formState: formState,
            phone: phone,
            confirmPassword: confirmPassword,
          ),
          body: RigisterScreenBody(
            userName: userName,
        
            formState: formState,
            email: email,
            phone: phone,
            password: password,
            confirmPassword: confirmPassword,
          ),
        ),
      ),
    );
  }
}
