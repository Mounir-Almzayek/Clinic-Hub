import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/utils/async_runner.dart';
import 'booking_event.dart';
import 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  BookingBloc() : super(BookingInitial()) {
    final AsyncRunner<void> bookingRunner = AsyncRunner();

    on<ConfirmBooking>((event, emit) async {
      await bookingRunner.run(
        task: (_) async {
          await Future.delayed(const Duration(milliseconds: 500));
        },
        onStart: (){
          emit(BookingLoading());
        },
        onSuccess: (_) {
          emit(BookingSuccess());
        },
        onError: (err) => emit(BookingFailure(err.toString())),
      );
      emit(BookingLoading());
    });
  }
}
