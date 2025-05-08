import '../../data/models/doctor_info.dart';

abstract class DoctorState {}

class DoctorInitial extends DoctorState {}

class DoctorLoading extends DoctorState {}

class DoctorsLoaded extends DoctorState {
  final List<DoctorInfo> doctors;
  DoctorsLoaded(this.doctors);
}

class DoctorSearchResults extends DoctorState {
  final List<DoctorInfo> results;
  DoctorSearchResults(this.results);
}

class DoctorError extends DoctorState {
  final String message;
  DoctorError(this.message);
}
