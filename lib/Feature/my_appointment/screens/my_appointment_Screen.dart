import 'package:docdoc_app/Feature/my_appointment/screens/widget/listview_to_show_appointment_completed_or_cancled.dart';
import 'package:flutter/material.dart';

class MyAppointmentScreen extends StatelessWidget {
  const MyAppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child:  Column(
            children: [
              const Text(
                'My Appointment',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              
              
                Expanded(child: ListViewToShowAllAppointment()),
            ],
          ),
      ),
    );
  }
}

