import '../../data/models/speciality_model.dart';

abstract class SpecialityEvent {}

class LoadSpecialities extends SpecialityEvent {}

class SelectSpeciality extends SpecialityEvent {
  final SpecialityModel selected;

  SelectSpeciality(this.selected);
}
