import '../../data/models/speciality_response.dart';

abstract class SpecialityEvent {}

class LoadSpecialities extends SpecialityEvent {}

class SelectSpeciality extends SpecialityEvent {
  final SpecialityResponse selected;

  SelectSpeciality(this.selected);
}
