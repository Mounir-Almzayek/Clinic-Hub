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

  factory AppointmentResponse.fromJson(Map<String, dynamic> json) {
    return AppointmentResponse(
      json['id'] as int,
      json['doctorName'] as String,
      json['patientName'] as String,
      json['date'] as String,
      RecipeResponse.fromJson(json['recipe'] as Map<String, dynamic>),
      json['status'] as String,
    );
  }
}
