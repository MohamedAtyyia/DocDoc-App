import 'package:flutter/material.dart';

class ShowAppointmentDate extends StatelessWidget {
  const ShowAppointmentDate({super.key, this.startTime, this.endTime});
  final String? startTime;
  final String? endTime;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            startTime ?? 'Monday, October 16, 2023 5:00 PM',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xff667085),
            ),
          ),
        ),

        Expanded(
          child: Text(
            endTime ?? 'Monday, October 16, 2023 5:00 PM',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xff667085),
            ),
          ),
        ),
      ],
    );
  }
}
