import 'package:docdoc_app/Feature/profile/screens/widget/list_view_to_show_widget.dart';
import 'package:docdoc_app/core/util/assets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController userName;
  late TextEditingController email;
  late TextEditingController phone;
  late GlobalKey<FormState> formState;
  @override
  void initState() {
    userName = TextEditingController();
    email = TextEditingController();
    phone = TextEditingController();
    formState = GlobalKey();
    super.initState();
  }

  @override
  void dispose() {
    userName.dispose();
    email.dispose();
    phone.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Form(
        key: formState,
        child: Column(
          children: [
            Expanded(flex: 15, child: SizedBox()),
            Expanded(
              flex: 85,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    width: double.infinity,
                    decoration: showBoxDecoration(),
                    child: ListViewToShowFormUpdateAndBottoms(
                      userName: userName,
                      email: email,
                      phone: phone,
                      formState: formState,
                    ),
                  ),
                  showAvtar(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget showAvtar() => Positioned(
    right: 0,
    left: 0,
    top: -45.h,
    child: Image.asset(Assets.profileImage, width: 100.w, height: 100.h),
  );

  BoxDecoration showBoxDecoration() {
    return const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(50),
        topRight: Radius.circular(50),
      ),
    );
  }
}
