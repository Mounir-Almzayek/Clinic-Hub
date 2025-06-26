import '../../data/models/speciality_response.dart';

abstract class SpecialityState {}

class SpecialityInitial extends SpecialityState {}

class SpecialityLoading extends SpecialityState {}

class SpecialityLoaded extends SpecialityState {
  final List<SpecialityResponse> specialities;
  final SpecialityResponse selected;

  SpecialityLoaded({required this.specialities, required this.selected});
}

class SpecialityError extends SpecialityState {
  final String message;
  SpecialityError(this.message);
}
