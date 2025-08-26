import 'package:flutter/material.dart';

class ShowLogoPayment extends StatelessWidget {
  const ShowLogoPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: Color(0xffF1F1F1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Image.network(
            'https://www.venturehow.com/wp-content/uploads/2021/12/paymo.png',
            width: 50,
            height: 40,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 3,
          children: [
            Text(
              'Paymob',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            Text(
              '***** ***** ***** 37842',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Color(0xff616161),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
