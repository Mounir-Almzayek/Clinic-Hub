import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/available_day.dart';
import '../../data/models/booking_request.dart';
import '../../data/repositories/available_day_repository.dart';
import 'day_event.dart';
import 'day_state.dart';

class DayBloc extends Bloc<DayEvent, DayState> {
  final AsyncRunner<List<AvailableDay>> dayRunner = AsyncRunner(
    multipleCallsBehavior: MultipleCallsBehavior.abortOld,
  );

  DayBloc() : super(DayInitial()) {
    on<FetchAvailableDays>((event, emit) async {
      await dayRunner.run(
        task: (cancelToken) async {
          final bookingRequest = BookingRequest(
            doctorId: event.doctorId,
            date: event.month,
          );
          final days = await AvailableDayRepository.getAvailableDays(
            bookingRequest,
            cancelToken: cancelToken,
          );
          int firstAvailableIndex = days.indexWhere((e) => e.isAvailable);
          return days
              .mapIndexed((i, e) =>
                  i == firstAvailableIndex ? e.copyWith(isSelected: true) : e)
              .toList();
        },
        onStart: () {
          emit(DayLoading());
        },
        onSuccess: (updatedDays) {
          emit(DayLoaded(updatedDays));
        },
        onError: (err) => emit(DayError(err.toString())),
      );
    });

    on<SelectDay>((event, emit) {
      if (state is DayLoaded) {
        final updated = (state as DayLoaded)
            .days
            .map((d) => d.copyWith(isSelected: d.date == event.date))
            .toList();
        emit(DayLoaded(updated));
      }
    });
  }
}
