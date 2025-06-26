import 'package:project1/data/models/doctor_response.dart';

abstract class DoctorInfoState {}

class DoctorInfoInitial extends DoctorInfoState{}

class DoctorInfoLoading extends DoctorInfoState{}

class DoctorInfoLoaded extends DoctorInfoState{
    final DoctorResponse doctorData;
  DoctorInfoLoaded(this.doctorData);
}


class DoctorInfoError extends DoctorInfoState {
  final String message;
  DoctorInfoError(this.message);
}