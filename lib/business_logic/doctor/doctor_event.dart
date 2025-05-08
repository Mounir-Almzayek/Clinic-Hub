import '../../data/models/speciality_model.dart';

abstract class DoctorEvent {}

class LoadDoctorsBySpeciality extends DoctorEvent {
  final SpecialityModel speciality;
  LoadDoctorsBySpeciality(this.speciality);
}

class SearchDoctors extends DoctorEvent {
  final String query;
  SearchDoctors(this.query);
}