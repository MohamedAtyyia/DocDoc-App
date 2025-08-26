part of 'booking_cubit.dart';

@immutable
abstract class BookingState {}

class BookingInitial extends BookingState {}

class BookingIsLoading extends BookingState {}

class BookingIsSuccess extends BookingState {}

class BookingIsFailure extends BookingState {
  final String errorMessage;

  BookingIsFailure({required this.errorMessage});
}


