import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/business_logic/speciality/speciality_event.dart';
import 'package:project1/business_logic/speciality/speciality_state.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/speciality_model.dart';

class SpecialityBloc extends Bloc<SpecialityEvent, SpecialityState> {
  final AsyncRunner<List<SpecialityModel>> specialityRunner = AsyncRunner();

  final List<SpecialityModel> _allSpecialities = [
    SpecialityModel(id: '1', nameAr: 'قلب', nameEn: 'Cardiology', iconUrl: 'https://www.svgrepo.com/show/525946/heart-pulse.svg'),
    SpecialityModel(id: '2', nameAr: 'أسنان', nameEn: 'Dentistry', iconUrl: 'https://www.svgrepo.com/show/366722/dentist.svg'),
    SpecialityModel(id: '3', nameAr: 'عيون', nameEn: 'Ophthalmology', iconUrl: 'https://www.svgrepo.com/show/525334/eye.svg'),
    SpecialityModel(id: '4', nameAr: 'أعصاب', nameEn: 'Neurology', iconUrl: 'https://www.svgrepo.com/show/482780/brain-3.svg'),
    SpecialityModel(id: '5', nameAr: 'أطفال', nameEn: 'Pediatrics', iconUrl: 'https://www.svgrepo.com/show/487041/baby.svg'),
    SpecialityModel(id: '6', nameAr: 'عظام', nameEn: 'Orthopedics', iconUrl: 'https://www.svgrepo.com/show/237548/bones-pet.svg'),
  ];

  SpecialityBloc() : super(SpecialityInitial()) {
    on<LoadSpecialities>(_onLoad);
    on<SelectSpeciality>(_onSelect);
  }

  Future<void> _onLoad(LoadSpecialities event, Emitter<SpecialityState> emit) async {
    await specialityRunner.run(
      task: (_) async {
        await Future.delayed(const Duration(milliseconds: 500));
        return _allSpecialities;
      },
      onStart: (){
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
      emit(SpecialityLoaded(specialities: current.specialities, selected: event.selected));
    }
  }
}
