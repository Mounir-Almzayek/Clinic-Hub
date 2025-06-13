import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/available_hour.dart';
import 'hour_event.dart';
import 'hour_state.dart';

class HourBloc extends Bloc<HourEvent, HourState> {
  HourBloc() : super(HourInitial()) {
    final AsyncRunner<List<AvailableHour>> specialityRunner = AsyncRunner();

    on<FetchAvailableHours>((event, emit) async {
      await specialityRunner.run(
        task: (_) async {
          await Future.delayed(const Duration(milliseconds: 500));
          final hours = List.generate(8, (i) => AvailableHour(hour: DateTime(event.date.year, event.date.month, event.date.day, 9 + i)));
          return hours.mapIndexed((i, h) => i == 0 ? h.copyWith(isSelected: true) : h).toList();
        },
        onStart: (){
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
        final updated = (state as HourLoaded).hours.map((h) => h.copyWith(isSelected: h.hour == event.hour)).toList();
        emit(HourLoaded(updated));
      }
    });
  }
}