import '../../data/models/speciality_response.dart';

abstract class DoctorEvent {}

class LoadDoctorsBySpeciality extends DoctorEvent {
  final SpecialityResponse speciality;
  LoadDoctorsBySpeciality(this.speciality);
}

class SearchDoctors extends DoctorEvent {
  final String query;
  SearchDoctors(this.query);
}
