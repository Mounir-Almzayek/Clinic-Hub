import '../../data/models/doctors_response.dart';

abstract class DoctorState {}

class DoctorInitial extends DoctorState {}

class DoctorLoading extends DoctorState {}

class DoctorsLoaded extends DoctorState {
  final List<DoctorsResponse> doctors;
  DoctorsLoaded(this.doctors);
}

class DoctorSearchResults extends DoctorState {
  final List<DoctorsResponse> results;
  DoctorSearchResults(this.results);
}

class DoctorError extends DoctorState {
  final String message;
  DoctorError(this.message);
}
