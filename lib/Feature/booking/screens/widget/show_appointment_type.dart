import 'package:docdoc_app/Feature/booking/screens/widget/item_appointment_type.dart';
import 'package:docdoc_app/core/util/assets.dart';
import 'package:docdoc_app/core/util/enum.dart';
import 'package:flutter/material.dart';

class ShowAppointmentType extends StatelessWidget {
  ShowAppointmentType({super.key, });

  final ValueNotifier<AppointmentType?> selectedType =
      ValueNotifier<AppointmentType?>(AppointmentType.inPerson);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ItemAppointmentType(
          image: Assets.profile,
          title: 'In Person',
          value: AppointmentType.inPerson,
          selectedType: selectedType,
        ),
        ItemAppointmentType(
          image: Assets.video,
          title: 'Video Call',
          value: AppointmentType.video,
          selectedType: selectedType,
        ),
        ItemAppointmentType(
          image: Assets.phon,
          title: 'Phone Call',
          value: AppointmentType.phone,
          selectedType: selectedType,
        ),
      ],
    );
  }
}

