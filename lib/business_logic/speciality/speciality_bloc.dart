import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/speciality/speciality_event.dart';
import 'package:project1/business_logic/speciality/speciality_state.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/speciality_response.dart';
import '../../data/repositories/speciality_repository.dart';

class SpecialityBloc extends Bloc<SpecialityEvent, SpecialityState> {
  final AsyncRunner<List<SpecialityResponse>> specialityRunner = AsyncRunner();

  SpecialityBloc() : super(SpecialityInitial()) {
    on<LoadSpecialities>(_onLoad);
    on<SelectSpeciality>(_onSelect);
  }

  Future<void> _onLoad(
      LoadSpecialities event, Emitter<SpecialityState> emit) async {
    await specialityRunner.run(
      task: (_) async {
        final specs = await SpecialityRepository.getSpecialities();
        return specs;
      },
      onStart: () {
        emit(SpecialityLoading());
      },
      onSuccess: (specs) {
        specs.first.isSelected = true;
        emit(SpecialityLoaded(specialities: specs, selected: specs.first));
      },
      onError: (err) => emit(SpecialityError(err.toString())),
    );
  }

  void _onSelect(SelectSpeciality event, Emitter<SpecialityState> emit) {
    if (state is SpecialityLoaded) {
      final current = state as SpecialityLoaded;
      for (var spec in current.specialities) {
        spec.isSelected = spec.id == event.selected.id;
      }
      emit(SpecialityLoaded(
          specialities: current.specialities, selected: event.selected));
    }
  }
}