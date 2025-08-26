import 'package:docdoc_app/Feature/home/manager/bottomnavigation/bottomnavigation_cubit.dart';
import 'package:docdoc_app/core/util/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomnavigationCubit, BottomnavigationState>(
      builder: (context, state) {
        return Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent, 
            highlightColor: Colors.transparent, 
          ),
          child: BottomNavigationBar(
            elevation: 0,
            backgroundColor: Colors.white,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppColor.primary,
            unselectedItemColor: Colors.black,
            iconSize: 26,
            onTap: (value) {
              context.read<BottomnavigationCubit>().changeScreen(value);
            },
            currentIndex: context.read<BottomnavigationCubit>().currentIndex,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.calendar_month_outlined),
                label: '',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
            ],
          ),
        );
      },
    );
  }
}
