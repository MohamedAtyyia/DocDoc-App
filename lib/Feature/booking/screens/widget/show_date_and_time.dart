import 'package:flutter/material.dart';

class ShowAppointmentDetails extends StatelessWidget {
  const ShowAppointmentDetails({
    super.key,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.color,
  });
  final String image;
  final String title;
  final String subTitle;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          spacing: 18,
          children: [
            Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(18),
              ),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Image.asset(image, width: 24, height: 24),
            ),
            Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                Text(
                  subTitle,
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
