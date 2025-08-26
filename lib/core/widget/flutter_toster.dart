import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

void showFlutterToster({required String msg, required Color backgroundColor,required BuildContext context ,StyledToastPosition? position , Duration? duration})=>showToast(msg,
   context: context,
   animation: StyledToastAnimation.scale,
   reverseAnimation: StyledToastAnimation.fade,
   position:position?? StyledToastPosition.bottom,
   animDuration: Duration(seconds: 1),
   duration:duration ?? Duration(seconds: 4),
   curve: Curves.easeInOutCubicEmphasized,
   reverseCurve: Curves.easeInOutCubicEmphasized,
   backgroundColor: backgroundColor,
   borderRadius: BorderRadius.circular(40)
);


// void showAlertDialog({required BuildContext context}) {
//     AwesomeDialog(
//       context: context,
//       dialogType: DialogType.warning,
//       animType: AnimType.bottomSlide,
//       title: 'Hold on!',
//       desc: 'You haven\'t confirmed your booking yet. Are you sure you want to leave?',
//       btnCancelText: 'Stay',
//       btnCancelOnPress: (){

//       },
//       btnOkText: 'Leave',
//       btnOkOnPress: () {
//         Navigator.of(context).pop(); 
//       },
//     ).show();
//   }