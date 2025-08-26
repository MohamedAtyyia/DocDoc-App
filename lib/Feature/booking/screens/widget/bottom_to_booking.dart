import 'package:docdoc_app/Feature/booking/data/model/booking_model.dart';
import 'package:docdoc_app/Feature/booking/manager/booking_cubit.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:docdoc_app/core/util/color.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/util/helper.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:docdoc_app/core/widget/custom_bottom.dart';
import 'package:docdoc_app/core/widget/flutter_toster.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomToBooking extends StatelessWidget {
  const BottomToBooking({super.key});

  @override
  Widget build(BuildContext context) {
    var bookingModel = getIt.get<BookingModel>();

    return BlocListener<BookingCubit, BookingState>(
      listener: (context, state) {
        if (state is BookingIsLoading) {
          context.showProgress();
        } else if (state is BookingIsFailure) {
          context.dismissProgress();
          showFlutterToster(
            msg: state.errorMessage,
            backgroundColor: Colors.red,
            context: context,
          );
        } else {
          context.dismissProgress();
          showFlutterToster(
            msg: "Booking successful ✅",
            backgroundColor: AppColor.lightGreen,
            context: context,
          );
          context.pushNamed(AppRoutName.bookingScuccessScreen);
        }
      },
      child: CustomBottom(
        title: 'Book Now',
        onTap: () async {
          context.read<BookingCubit>().booking(
            idDoctor: bookingModel.doctorModel.id.toString(),
            time: formatDateAndTime(
              date: bookingModel.date,
              time: bookingModel.time,
            ),
          );
        },
      ),
    );
  }

  String formatDateAndTime({required String date, required String time}) {
    List<String> timeParts = time.split(RegExp(r'[: ]')); // ["02", "00", "PM"]
    int hour = int.parse(timeParts[0]);
    int minute = int.parse(timeParts[1]);
    String period = timeParts[2];

    if (period == "PM" && hour != 12) {
      hour += 12;
    } else if (period == "AM" && hour == 12) {
      hour = 0;
    }
    DateTime dateTime = DateTime.parse(
      date,
    ).copyWith(hour: hour, minute: minute);

    return formatDate(dateTime);
  }
}
