import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/available_hour.dart';
import '../../data/models/booking_request.dart';
import '../../data/repositories/available_hour_repository.dart';
import 'hour_event.dart';
import 'hour_state.dart';

class HourBloc extends Bloc<HourEvent, HourState> {
  final AsyncRunner<List<AvailableHour>> hourRunner = AsyncRunner(
    multipleCallsBehavior: MultipleCallsBehavior.abortOld,
  );

  HourBloc() : super(HourInitial()) {
    on<FetchAvailableHours>((event, emit) async {
      await hourRunner.run(
        task: (cancelToken) async {
          final bookingRequest = BookingRequest(
            doctorId: event.doctorId,
            date: event.date,
          );
          final hours = await AvailableHourRepository.getAvailableHours(
            bookingRequest,
            cancelToken: cancelToken,
          );
          int firstAvailableIndex = hours.indexWhere((h) => h.available);
          return hours
              .mapIndexed((i, h) =>
                  i == firstAvailableIndex ? h.copyWith(isSelected: true) : h)
              .toList();
        },
        onStart: () {
          emit(HourLoading());
        },
        onSuccess: (updatedHours) {
          emit(HourLoaded(updatedHours));
        },
        onError: (err) => emit(HourError(err.toString())),
      );
    });

    on<SelectHour>((event, emit) {
      if (state is HourLoaded) {
        final updated = (state as HourLoaded)
            .hours
            .map((h) => h.copyWith(isSelected: h.start == event.hour))
            .toList();
        emit(HourLoaded(updated));
      }
    });
  }
}
