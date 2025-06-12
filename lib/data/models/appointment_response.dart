import 'package:project1/data/models/recipe_response.dart';

class AppointmentResponse {
  final int id;
  final String doctorName;
  final String patientName;
  final String date;
  final RecipeResponse recipe;
  final String status;

  AppointmentResponse(
    this.id,
    this.doctorName,
    this.patientName,
    this.date,
    this.recipe,
    this.status,
  );
}