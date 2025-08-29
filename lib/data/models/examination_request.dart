import 'diagnosis_request.dart';
import 'analysis_request.dart';
import 'medicine_request.dart';

class ExaminationRequest {
  final int patientId;
  final int? sessionId;
  final List<DiagnosisRequest> diagnoses;
  final List<AnalysisRequest> analyses;
  final List<MedicineRequest> medicines;

  ExaminationRequest({
    required this.patientId,
    this.sessionId,
    required this.diagnoses,
    required this.analyses,
    required this.medicines,
  });

  ExaminationRequest copyWith({
    int? patientId,
    int? sessionId,
    List<DiagnosisRequest>? diagnoses,
    List<AnalysisRequest>? analyses,
    List<MedicineRequest>? medicines,
  }) {
    return ExaminationRequest(
      patientId: patientId ?? this.patientId,
      sessionId: sessionId ?? this.sessionId,
      diagnoses: diagnoses ?? this.diagnoses,
      analyses: analyses ?? this.analyses,
      medicines: medicines ?? this.medicines,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'diagnoses': diagnoses.map((d) => d.toJson()).toList(),
      'analysiss': analyses.map((a) => a.toJson()).toList(),
      'medicines': medicines.map((m) => m.toJson()).toList(),
    };

    if (sessionId != null) {
      json['appointment_id'] = sessionId;
    } else {
      json['patient_id'] = patientId;
    }

    return json;
  }
}
