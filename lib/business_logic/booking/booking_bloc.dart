import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/api_response.dart';
import '../../data/repositories/confirm_booking_repository.dart';
import 'booking_event.dart';
import 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  BookingBloc() : super(BookingInitial()) {
    final AsyncRunner<ApiResponse> bookingRunner = AsyncRunner();

    on<ConfirmBooking>((event, emit) async {
      await bookingRunner.run(
        task: (_) async {
          final response =
              await ConfirmBookingRepository.confirmBooking(event.request);
          return response;
        },
        onStart: () {
          emit(BookingLoading());
        },
        onSuccess: (response) {
          emit(BookingSuccess(response));
        },
        onError: (err) => emit(BookingFailure(err.toString())),
      );
    });
  }
}
