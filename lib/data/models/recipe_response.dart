import 'package:project1/data/models/analysis_response.dart';
import 'package:project1/data/models/diagnosis_response.dart';
import 'package:project1/data/models/medicine_response.dart';

class RecipeResponse {
  final List<DiagnosisResponse> diagnostics;
  final List<AnalysisResponse> analyzes;
  final List<MedicineResponse> medicine;

  RecipeResponse(
    this.diagnostics,
    this.analyzes,
    this.medicine,
  );

  factory RecipeResponse.fromJson(Map<String, dynamic> json) {
    return RecipeResponse(
      (json['diagnostics'] as List?)
              ?.map((item) => DiagnosisResponse.fromJson(item))
              .toList() ??
          [],
      (json['analyzes'] as List?)
              ?.map((item) => AnalysisResponse.fromJson(item))
              .toList() ??
          [],
      (json['medicines'] as List? ?? json['medicine'] as List?)
              ?.map((item) => MedicineResponse.fromJson(item))
              .toList() ??
          [],
    );
  }
}
