import 'package:flutter/material.dart';

class ShowTextBooking extends StatelessWidget {
  const ShowTextBooking({super.key, required this.title});
  final String title ;
  @override
  Widget build(BuildContext context) {
    return       Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600));
  }
}