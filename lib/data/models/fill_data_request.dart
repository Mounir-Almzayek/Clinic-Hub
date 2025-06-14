import '../../app/enums/gender.dart';

class FillDataRequest {
  final String firstName;
  final String middleName;
  final String lastName;
  final String motherName;
  final String birthdate;
  final String nationalNumber;
  final Gender gender;

  const FillDataRequest({
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.motherName,
    required this.birthdate,
    required this.nationalNumber,
    required this.gender,
  });

  FillDataRequest copyWith({
    String? firstName,
    String? middleName,
    String? lastName,
    String? motherName,
    String? birthdate,
    String? nationalNumber,
    Gender? gender,
  }) {
    return FillDataRequest(
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      motherName: motherName ?? this.motherName,
      birthdate: birthdate ?? this.birthdate,
      nationalNumber: nationalNumber ?? this.nationalNumber,
      gender: gender ?? this.gender,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'middle_name': middleName,
      'last_name': lastName,
      'mother_name': motherName,
      'birth_day': birthdate,
      'national_number': nationalNumber,
      'gender': gender.toString().split('.').last,
    };
  }
}
