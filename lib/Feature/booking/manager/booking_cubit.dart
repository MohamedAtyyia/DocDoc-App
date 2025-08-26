import 'package:bloc/bloc.dart';
import 'package:docdoc_app/Feature/booking/data/repo/home_repo_booking_imple.dart';
import 'package:meta/meta.dart';

part 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  BookingCubit(this.homeRepoBookingImple) : super(BookingInitial());
  final HomeRepoBookingImple homeRepoBookingImple;

  bool canPop = true;

  Future<void> booking({required String idDoctor, required String time}) async {
    emit(BookingIsLoading());
    var result = await homeRepoBookingImple.booking(
      idDoctor: idDoctor,
      time: time,
    );
  result.fold(
        (l) => emit(BookingIsFailure(errorMessage: l.message)),
        (r) => emit(BookingIsSuccess()),
      );
  }
}
