import 'package:docdoc_app/Feature/booking/data/model/booking_model.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/item_time.dart';
import 'package:docdoc_app/core/util/color.dart';
import 'package:docdoc_app/core/util/helper.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:flutter/material.dart';

class GridViewToShowTime extends StatefulWidget {
  const GridViewToShowTime({
    super.key,
    required this.startTime,
    required this.endTime,
  });
  final String startTime;
  final String endTime;
  @override
  State<GridViewToShowTime> createState() => _GridViewToShowTimeState();
}

class _GridViewToShowTimeState extends State<GridViewToShowTime> {
  List<String> hours = [];

  int currentIndex = 0;
  @override
  void initState() {
  hours =   getHoursBetween(widget.startTime, widget.endTime);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 4 / 1,
      ),
      itemCount: hours.length,
      itemBuilder: (context, index) => InkWell(
        onTap: () {
          currentIndex = index;
          getIt.get<BookingModel>().time = hours[index];
          setState(() {});
        },
        child: ItemTime(
          houre: hours[index],
          backgroundColor: index == currentIndex
              ? AppColor.primary
              : Color(0xffF2F4F7),
          textColor: index == currentIndex ? Colors.white : Color(0xff9E9E9E),
        ),
      ),
    );
  }
}
