import 'dart:developer';

import 'package:docdoc_app/Feature/home/manager/home_screen_cubit/home_screen_cubit.dart';
import 'package:docdoc_app/core/data/local_data/flutter_secure_storafe.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShowUserName extends StatelessWidget {
  const ShowUserName({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<HomeScreenCubit>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ValueListenableBuilder<String>(
          valueListenable: LocalUserData.userNameNotifier,
          builder: (context, userName, child) {
            log('1');
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi, $userName !',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Text(
                  'How Are you Today?',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xff616161),
                  ),
                ),
              ],
            );
          },
        ),

        GestureDetector(
          onTap: () async {
            if (cubit.allDoctor.isNotEmpty) {
              context.pushNamed(
                AppRoutName.search,

              );
            }
          },
          child: const CircleAvatar(
            radius: 24,
            backgroundColor: Color(0xffF5F5F5),
            child: Icon(Icons.search, size: 32),
          ),
        ),
      ],
    );
  }
}
