part of 'prescription_bloc.dart';

abstract class PrescriptionEvent extends Equatable {
  const PrescriptionEvent();
  @override
  List<Object?> get props => [];
}

class SetPatientId extends PrescriptionEvent {
  final String patientId;
  const SetPatientId(this.patientId);
  @override
  List<Object?> get props => [patientId];
}

class AddDiagnosis extends PrescriptionEvent {
  final DiagnosisRequest diagnosis;
  const AddDiagnosis(this.diagnosis);
  @override
  List<Object?> get props => [diagnosis];
}

class RemoveDiagnosis extends PrescriptionEvent {
  final int index;
  const RemoveDiagnosis(this.index);
  @override
  List<Object?> get props => [index];
}

class UpdateDiagnosis extends PrescriptionEvent {
  final int index;
  final DiagnosisRequest diagnosis;
  const UpdateDiagnosis(this.index, this.diagnosis);
  @override
  List<Object?> get props => [index, diagnosis];
}

class AddAnalysis extends PrescriptionEvent {
  final AnalysisRequest analysis;
  const AddAnalysis(this.analysis);
  @override
  List<Object?> get props => [analysis];
}

class RemoveAnalysis extends PrescriptionEvent {
  final int index;
  const RemoveAnalysis(this.index);
  @override
  List<Object?> get props => [index];
}

class UpdateAnalysis extends PrescriptionEvent {
  final int index;
  final AnalysisRequest analysis;
  const UpdateAnalysis(this.index, this.analysis);
  @override
  List<Object?> get props => [index, analysis];
}

class AddMedicine extends PrescriptionEvent {
  final MedicineRequest medicine;
  const AddMedicine(this.medicine);
  @override
  List<Object?> get props => [medicine];
}

class RemoveMedicine extends PrescriptionEvent {
  final int index;
  const RemoveMedicine(this.index);
  @override
  List<Object?> get props => [index];
}

class UpdateMedicine extends PrescriptionEvent {
  final int index;
  final MedicineRequest medicine;
  const UpdateMedicine(this.index, this.medicine);
  @override
  List<Object?> get props => [index, medicine];
}

class SubmitPrescription extends PrescriptionEvent {
  const SubmitPrescription();
}

class ResetPrescription extends PrescriptionEvent {
  const ResetPrescription();
}
