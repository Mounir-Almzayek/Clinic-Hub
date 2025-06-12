import 'package:project1/data/models/analysis_response.dart';
import 'package:project1/data/models/diagnosis_response.dart';

class RecipeResponse {
  final List<DiagnosisResponse> diagnostics;
  final List<AnalysisResponse> analyzes;

  RecipeResponse(
    this.diagnostics,
    this.analyzes,
  );
}