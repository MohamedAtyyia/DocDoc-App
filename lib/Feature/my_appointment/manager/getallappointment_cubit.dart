import 'package:bloc/bloc.dart';
import 'package:docdoc_app/Feature/booking/data/model/appointment_response.dart';
import 'package:docdoc_app/Feature/my_appointment/data/repo/home_repo_all_booking_imple.dart';
import 'package:meta/meta.dart';

part 'getallappointment_state.dart';

class GetallappointmentCubit extends Cubit<GetallappointmentState> {
  GetallappointmentCubit(this.homeRepoGetAllBookingImple)
    : super(GetallappointmentInitial());

  final HomeRepoGetAllBookingImple homeRepoGetAllBookingImple;


  Future<void> getAllAppointment() async {
    emit(GetallappointmentIsLoading());
    var result = await homeRepoGetAllBookingImple.getAllBooking();
    result.fold(
      (l) => emit(GetallappointmentIsFaiulre(errorMessage: l.message)),
      (r) => emit(GetallappointmentIsSuccess(allAppointment: r)),
    );
  }
}
