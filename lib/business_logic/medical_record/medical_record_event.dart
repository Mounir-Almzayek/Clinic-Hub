abstract class MedicalRecordEvent {}

class LoadMedicalRecord extends MedicalRecordEvent {
  final int patientId;
  LoadMedicalRecord(this.patientId);
}
