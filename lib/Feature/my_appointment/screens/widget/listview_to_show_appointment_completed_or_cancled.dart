import 'package:docdoc_app/Feature/category/screens/widget/show_error_message.dart';
import 'package:docdoc_app/Feature/my_appointment/manager/getallappointment_cubit.dart';
import 'package:docdoc_app/Feature/my_appointment/screens/widget/item_appointment_complete_or_cancled.dart';
import 'package:docdoc_app/core/widget/list_empty.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ListViewToShowAllAppointment extends StatelessWidget {
  const ListViewToShowAllAppointment({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: BlocBuilder<GetallappointmentCubit, GetallappointmentState>(
        builder: (context, state) {
          if (state is GetallappointmentIsSuccess) {
            return state.allAppointment.isEmpty
                ? ListIsEmptyWidget()
                : ListView.builder(
                    itemCount: state.allAppointment.length,
                    itemBuilder: (context, index) => ItemAppointment(
                      appointmentmodel: state.allAppointment[index],
                    ),
                  );
          } else if (state is GetallappointmentIsFaiulre) {
            return ShowErorrMessage(errorMessage: state.errorMessage);
          } else {
            return ListView.builder(
              itemCount: 12,
              itemBuilder: (context, index) =>
                  const Skeletonizer(enabled: true, child: ItemAppointment()),
            );
          }
        },
      ),
    );
  }
}
