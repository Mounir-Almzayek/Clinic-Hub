import 'package:project1/data/models/analysis_response.dart';
import 'package:project1/data/models/diagnosis_response.dart';
import 'package:project1/data/models/medicine_response.dart';

class MedicalRecordResponse {
  final String fullName;
  final int age;
  final String gender;
  final List<DiagnosisResponse> diagnostics;
  final List<AnalysisResponse> analyzes;
  final List<MedicineResponse> medicines;

  MedicalRecordResponse({
    required this.fullName,
    required this.age,
    required this.gender,
    required this.diagnostics,
    required this.analyzes,
    required this.medicines,
  });

  factory MedicalRecordResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> diagnosticsJson =
        (json['diagnostics'] as List?) ?? const [];
    final List<dynamic> analyzesJson = (json['analyzes'] as List?) ?? const [];
    final List<dynamic> medicinesJson =
        (json['medicines'] as List?) ?? const [];

    return MedicalRecordResponse(
      fullName: (json['full_name'] ?? json['fullName'] ?? '').toString(),
      age: int.tryParse((json['age'] ?? 0).toString()) ?? 0,
      gender: (json['gender'] ?? '').toString(),
      diagnostics: diagnosticsJson
          .map((e) => DiagnosisResponse.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      analyzes: analyzesJson
          .map((e) => AnalysisResponse.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      medicines: medicinesJson
          .map((e) => MedicineResponse.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }
}
