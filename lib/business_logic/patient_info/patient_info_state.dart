import 'package:project1/data/models/patient_response.dart';

abstract class PatientInfoState {}

class PatientInfoInitial extends PatientInfoState{}

class PatientInfoLoading extends PatientInfoState{}

class PatientInfoLoaded extends PatientInfoState{
    final PatientResponse patientData;
  PatientInfoLoaded(this.patientData);
}


class PatientInfoError extends PatientInfoState {
  final String message;
  PatientInfoError(this.message);
}