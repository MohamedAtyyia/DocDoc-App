import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:docdoc_app/Feature/booking/data/model/booking_model.dart';
import 'package:docdoc_app/core/util/color.dart';
import 'package:docdoc_app/core/util/helper.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:flutter/material.dart';

class SelectDate extends StatelessWidget {
  const SelectDate({super.key, });


  @override
  Widget build(BuildContext context) {
    return DatePicker(
      height: 90,
      width: 65,
      DateTime.now(),
      initialSelectedDate: DateTime.now(),
      selectionColor: AppColor.primary,

      onDateChange: (date) {
        getIt.get<BookingModel>().date =formatDate(date);
      },
    );
  }
}
