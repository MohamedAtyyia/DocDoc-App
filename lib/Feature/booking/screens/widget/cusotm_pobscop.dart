import 'package:docdoc_app/Feature/booking/manager/booking_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomPopScop extends StatefulWidget {
  const CustomPopScop({super.key, required this.child});
  final Widget child;

  @override
  State<CustomPopScop> createState() => _CustomPopScopState();
}

class _CustomPopScopState extends State<CustomPopScop> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingCubit, BookingState>(
      listener: (context, state) {
        if (state is BookingIsLoading) {
          context.read<BookingCubit>().canPop = false;
        } else {
          context.read<BookingCubit>().canPop = true;
        }
      },
      builder: (context, state) {
        return PopScope(
          canPop: context.read<BookingCubit>().canPop,
          child: widget.child,
          onPopInvokedWithResult: (route, result) async {},
        );
      },
    );

  }
}
