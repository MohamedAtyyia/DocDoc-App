part of 'getallappointment_cubit.dart';

@immutable
abstract class GetallappointmentState {}

class GetallappointmentInitial extends GetallappointmentState {}


class GetallappointmentIsLoading extends GetallappointmentState {}

class GetallappointmentIsFaiulre extends GetallappointmentState {
  final String errorMessage;

  GetallappointmentIsFaiulre({required this.errorMessage});
}

class GetallappointmentIsSuccess extends GetallappointmentState {
  final List<AppointmentResponse> allAppointment;

  GetallappointmentIsSuccess({required this.allAppointment});
}


