import 'package:docdoc_app/Feature/booking/data/model/booking_model.dart';
import 'package:docdoc_app/Feature/booking/screens/widget/bottom_to_booking.dart';
import 'package:docdoc_app/core/util/extention.dart';
import 'package:docdoc_app/core/util/service_lecator.dart';
import 'package:flutter/material.dart';

class PaymentInformationWidget extends StatelessWidget {
  const PaymentInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var bookingModel = getIt.get<BookingModel>();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 22, vertical: 22),
      height: context.height * .33,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, -3),
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        spacing: 12,
        children: [
          SizedBox(width: context.width * .2, child: Divider(thickness: 3)),
          const SizedBox(height: 16),
          showtext(
            title: 'Subtotal',
            price: '\$ ${bookingModel.doctorModel.appointPrice}.00',
          ),
          showtext(title: 'Tax', price: '\$50'),

          showtext(
            title: 'Payment Total',
            price: '\$ ${bookingModel.doctorModel.appointPrice + 50}',
            textStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          BottomToBooking(),
        ],
      ),
    );
  }

  Widget showtext({
    required String title,
    required String price,
    TextStyle? textStyle,
  }) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style:
            textStyle ??
            TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: Color(0xffA5A5A5),
            ),
      ),
      Text(price, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
    ],
  );

}

