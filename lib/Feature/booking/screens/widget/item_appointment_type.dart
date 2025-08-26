import 'dart:ui';

import 'package:docdoc_app/Feature/booking/data/model/booking_model.dart';
import 'package:docdoc_app/core/util/enum.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:flutter/material.dart';

class ItemAppointmentType extends StatelessWidget {
  const ItemAppointmentType({
    super.key,
    required this.image,
    required this.title,
    required this.value,
    required this.selectedType,
  });

  final String image;
  final String title;
  final AppointmentType value;
  final ValueNotifier<AppointmentType?> selectedType;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: const Color(0xffEAF2FF),
              child: Image.asset(image, width: 24, height: 24),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
            ),
            const Spacer(),
            ValueListenableBuilder<AppointmentType?>(
              valueListenable: selectedType,
              builder: (context, selected, _) {
                return Radio<AppointmentType>(
                  value: value,
                  groupValue: selected,
                  onChanged: (value) {
                    selectedType.value = value!;
                    getIt.get<BookingModel>().appointmentType = value;
                  },
                );
              },
            ),
          ],
        ),
        const Divider(color: Color(0xffEDEDED), thickness: 1),
      ],
    );
  }
}
