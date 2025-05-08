import '../../data/models/speciality_model.dart';

abstract class SpecialityState {}

class SpecialityInitial extends SpecialityState {}

class SpecialityLoading extends SpecialityState {}

class SpecialityLoaded extends SpecialityState {
  final List<SpecialityModel> specialities;
  final SpecialityModel selected;

  SpecialityLoaded({required this.specialities, required this.selected});
}

class SpecialityError extends SpecialityState {
  final String message;
  SpecialityError(this.message);
}
