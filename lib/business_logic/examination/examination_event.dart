part of 'examination_bloc.dart';

abstract class ExaminationEvent extends Equatable {
  const ExaminationEvent();
  @override
  List<Object?> get props => [];
}

class SetPatientId extends ExaminationEvent {
  final int patientId;
  const SetPatientId(this.patientId);
  @override
  List<Object?> get props => [patientId];
}

class SetSessionId extends ExaminationEvent {
  final int sessionId;
  const SetSessionId(this.sessionId);
  @override
  List<Object?> get props => [sessionId];
}

class AddDiagnosis extends ExaminationEvent {
  final DiagnosisRequest diagnosis;
  const AddDiagnosis(this.diagnosis);
  @override
  List<Object?> get props => [diagnosis];
}

class RemoveDiagnosis extends ExaminationEvent {
  final int index;
  const RemoveDiagnosis(this.index);
  @override
  List<Object?> get props => [index];
}

class UpdateDiagnosis extends ExaminationEvent {
  final int index;
  final DiagnosisRequest diagnosis;
  const UpdateDiagnosis(this.index, this.diagnosis);
  @override
  List<Object?> get props => [index, diagnosis];
}

class AddAnalysis extends ExaminationEvent {
  final AnalysisRequest analysis;
  const AddAnalysis(this.analysis);
  @override
  List<Object?> get props => [analysis];
}

class RemoveAnalysis extends ExaminationEvent {
  final int index;
  const RemoveAnalysis(this.index);
  @override
  List<Object?> get props => [index];
}

class UpdateAnalysis extends ExaminationEvent {
  final int index;
  final AnalysisRequest analysis;
  const UpdateAnalysis(this.index, this.analysis);
  @override
  List<Object?> get props => [index, analysis];
}

class AddMedicine extends ExaminationEvent {
  final MedicineRequest medicine;
  const AddMedicine(this.medicine);
  @override
  List<Object?> get props => [medicine];
}

class RemoveMedicine extends ExaminationEvent {
  final int index;
  const RemoveMedicine(this.index);
  @override
  List<Object?> get props => [index];
}

class UpdateMedicine extends ExaminationEvent {
  final int index;
  final MedicineRequest medicine;
  const UpdateMedicine(this.index, this.medicine);
  @override
  List<Object?> get props => [index, medicine];
}

class SubmitExamination extends ExaminationEvent {
  const SubmitExamination();
}

class ResetExamination extends ExaminationEvent {
  const ResetExamination();
}
