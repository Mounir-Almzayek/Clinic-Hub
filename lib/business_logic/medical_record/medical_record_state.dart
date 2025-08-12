import 'package:project1/data/models/medical_record_response.dart';

abstract class MedicalRecordState {}

class MedicalRecordInitial extends MedicalRecordState {}

class MedicalRecordLoading extends MedicalRecordState {}

class MedicalRecordLoaded extends MedicalRecordState {
  final MedicalRecordResponse record;
  MedicalRecordLoaded(this.record);
}

class MedicalRecordError extends MedicalRecordState {
  final String message;
  MedicalRecordError(this.message);
}
