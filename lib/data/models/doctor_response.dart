import 'package:project1/data/models/patient_response.dart';

class DoctorResponse extends PatientResponse {
  int doctorId;
  int? escapeCounter;
  String bio;
  String imageUrl;
  int consultationDuration;
  String specialization;
  DoctorResponse({
    required super.id,
    required super.firstName,
    required super.middleName,
    required super.lastName,
    required super.number,
    required super.motherName,
    required super.birthdate,
    required super.nationalNumber,
    required super.gender,
    required super.dailyDosesNumber,
    required super.takenDoses,
    required super.balance,
    required this.doctorId,
    required this.escapeCounter,
    required this.bio,
    required this.imageUrl,
    required this.consultationDuration,
    required this.specialization,
  });

  factory DoctorResponse.fromJson(Map<String, dynamic> json) => DoctorResponse(
        doctorId: json["doctor_id"],
        id: json["id"],
        firstName: json["first_name"],
        middleName: json["middle_name"],
        lastName: json["last_name"],
        number: json["number"],
        motherName: json["mother_name"],
        birthdate: json["birth_day"],
        nationalNumber: json["national_number"],
        gender: json["gender"],
        dailyDosesNumber: json["daily_doses_number"],
        takenDoses: json["taken_doses"],
        balance: json["balance"] != null
            ? (double.tryParse(json["balance"].toString()) ?? 0.0).toInt()
            : null,
        escapeCounter: json["escape_counter"],
        bio: json["bio"],
        imageUrl: json["imageUrl"],
        consultationDuration: json["consultation_duration"],
        specialization: json["specialization"],
      );
}
