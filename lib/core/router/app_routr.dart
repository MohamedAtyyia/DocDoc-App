import 'package:docdoc_app/Feature/auth/screens/login_Screen.dart';
import 'package:docdoc_app/Feature/auth/screens/rigister_screen.dart';
import 'package:docdoc_app/Feature/booking/screens/booking_scuccess.dart';
import 'package:docdoc_app/Feature/booking/screens/confirm_booking.dart';
import 'package:docdoc_app/Feature/booking/screens/detrmine_date_booking.dart';
import 'package:docdoc_app/Feature/category/screens/show_all_category.dart';
import 'package:docdoc_app/Feature/details_doctor/screen/details_doctor.dart';
import 'package:docdoc_app/Feature/home/data/model/doctor_mdoel.dart';
import 'package:docdoc_app/Feature/home/screen/main_screen.dart';
import 'package:docdoc_app/Feature/onboarding/screen/on_boarding.dart';
import 'package:docdoc_app/Feature/search/screen/search_screen.dart';
import 'package:docdoc_app/Feature/see_all_deoctor/screen/see_all_doctor.dart';
import 'package:docdoc_app/Feature/splash/screen/splash_screen.dart';
import 'package:docdoc_app/core/router/app_rout_name.dart';
import 'package:flutter/widgets.dart';

abstract class AppRoutr {
  static Route? onGenerate(RouteSettings? settings) {
    switch (settings?.name) {
      // splash screen
      case AppRoutName.splashScreen:
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: SplashScreen(),
        );

      // onBoarding

      case AppRoutName.onBoardingScreen:
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: OnBoardingScreen(),
        );

      // login screen

      case AppRoutName.loginScreen:
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: LoginScreen(),
        );

      // rigister screen

      case AppRoutName.rigisterScreen:
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: RigisterScreen(),
        );
      // homescreen
      case AppRoutName.mainScreen:
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: MainScreen(),
        );
      // detrmineDateBooking
      case AppRoutName.detrmineDateBooking:
        final doctorModel = settings!.arguments as Doctor;

        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: DetrmineDateBooking(doctorModel: doctorModel),
        );
      // confrim boojing
      case AppRoutName.confirmBookingScreen:
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: ConfirmBookingScreen(),
        );
      // bookingScuccessScreen
      case AppRoutName.bookingScuccessScreen:
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: BookingScuccessScreen(),
        );
      // DetailsDoctorScreen
      case AppRoutName.detailsDoctorScreen:
        final doctorModel = settings!.arguments as Doctor;
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: DetailsDoctorScreen(doctorModel: doctorModel),
        );
      // see all doctor
      case AppRoutName.seeAllDoctorScreen:
        var allDoctor = settings!.arguments as List<Doctor>;
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: SeeAllDoctorScreen(allDoctor: allDoctor),
        );
      case AppRoutName.search:
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: SearchScreen()
        );
          case AppRoutName.allCategory:
        return PageRouteAnimation(
          direction: AxisDirection.right,
          child: ShowAllCategory()
        );

      default:
        return null;
    }
  }
}

class PageRouteAnimation extends PageRouteBuilder {
  PageRouteAnimation({required this.direction, required this.child})
    : super(
        reverseTransitionDuration: const Duration(milliseconds: 400),
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (context, animaition, secondaryAnimation) => child,
      );
  final Widget child;
  final AxisDirection direction;
  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => SlideTransition(
    position: Tween<Offset>(
      begin: getBeginigOffest(),
      end: Offset.zero,
    ).animate(animation),
    child: child,
  );
  Offset getBeginigOffest() {
    switch (direction) {
      case AxisDirection.up:
        return const Offset(0, 1);
      case AxisDirection.down:
        return const Offset(0, -1);
      case AxisDirection.right:
        return const Offset(1, 0);
      default:
        return const Offset(-1, 0);
    }
  }
}
