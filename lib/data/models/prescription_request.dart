import 'diagnosis_request.dart';
import 'analysis_request.dart';
import 'medicine_request.dart';

class PrescriptionRequest {
  final String patientId;
  final List<DiagnosisRequest> diagnoses;
  final List<AnalysisRequest> analyses;
  final List<MedicineRequest> medicines;

  PrescriptionRequest({
    required this.patientId,
    required this.diagnoses,
    required this.analyses,
    required this.medicines,
  });

  PrescriptionRequest copyWith({
    String? patientId,
    List<DiagnosisRequest>? diagnoses,
    List<AnalysisRequest>? analyses,
    List<MedicineRequest>? medicines,
  }) {
    return PrescriptionRequest(
      patientId: patientId ?? this.patientId,
      diagnoses: diagnoses ?? this.diagnoses,
      analyses: analyses ?? this.analyses,
      medicines: medicines ?? this.medicines,
    );
  }

  Map<String, dynamic> toJson() => {
        'patientId': patientId,
        'diagnoses': diagnoses.map((d) => d.toJson()).toList(),
        'analyses': analyses.map((a) => a.toJson()).toList(),
        'medicines': medicines.map((m) => m.toJson()).toList(),
      };
}
