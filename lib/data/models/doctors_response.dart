import 'package:project1/data/models/speciality_response.dart';

class DoctorsResponse {
  final String id;
  final String imageUrl;
  final String name;
  final String? bio;
  final SpecialityResponse speciality;
  int? sessionCost;

  DoctorsResponse(
      {required this.id,
      required this.imageUrl,
      required this.name,
      required this.bio,
      required this.speciality,
      this.sessionCost});

  factory DoctorsResponse.fromJson(Map<String, dynamic> json) {
    return DoctorsResponse(
        id: json['id'] as String,
        imageUrl: json['imageUrl'] as String,
        name: json['name'] as String,
        bio: json['bio'] as String?,
        speciality: SpecialityResponse.fromJson(
            json['speciality'] as Map<String, dynamic>),
        sessionCost: json['session_cost'] as int?);
  }
}
