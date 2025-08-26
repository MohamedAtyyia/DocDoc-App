import 'package:docdoc_app/core/data/local_data/flutter_secure_storafe.dart';
import 'package:docdoc_app/core/data/local_data/shared_preerences.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/router/app_routr.dart';
import 'package:docdoc_app/core/them/light_mode.dart';
import 'package:docdoc_app/core/util/bloc_observ.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MySharedPrefrence.init();

  FlutterSecureStorageService.init();
  await LocalUserData.getData();

  setup();

  Bloc.observer = const AppBlocObserver();

  runApp(const DocDocApp());
}

class DocDocApp extends StatelessWidget {
  const DocDocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          theme: lightTheme(),
          // darkTheme: ,
          themeMode: ThemeMode.light,
          debugShowCheckedModeBanner: false,
          onGenerateRoute: AppRoutr.onGenerate,
          initialRoute: AppRoutName.splashScreen,
          // home: ChangePasswordScreen(),
        );
      },
    );
  }
}
