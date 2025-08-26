import 'package:flutter/material.dart';

class ItemTime extends StatelessWidget {
  const ItemTime({
    super.key,
    required this.backgroundColor,
    required this.textColor, required this.houre,
  });
  final Color backgroundColor;
  final Color textColor;
  final String houre;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOutCubicEmphasized,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.symmetric(vertical: 14),
      child: Text(
        houre,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: textColor,
        ),
      ),
    );
  }
}
