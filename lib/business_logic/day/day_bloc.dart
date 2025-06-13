import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/available_day.dart';
import 'day_event.dart';
import 'day_state.dart';

class DayBloc extends Bloc<DayEvent, DayState> {
  DayBloc() : super(DayInitial()) {
    final AsyncRunner<List<AvailableDay>> dayRunner = AsyncRunner();

    on<FetchAvailableDays>((event, emit) async {
      await dayRunner.run(
        task: (_) async {
          await Future.delayed(const Duration(milliseconds: 500));
          final days = List.generate(7, (i) => AvailableDay(date: DateTime(event.month.year, event.month.month, i + 1)));
          return days.mapIndexed((i, e) => i == 0 ? e.copyWith(isSelected: true) : e).toList();
        },
        onStart: (){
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
        final updated = (state as DayLoaded).days.map((d) => d.copyWith(isSelected: d.date == event.date)).toList();
        emit(DayLoaded(updated));
      }
    });
  }
}
