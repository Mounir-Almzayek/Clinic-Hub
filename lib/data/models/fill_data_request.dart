import '../../app/enums/gender.dart';

class FillDataRequest {
  String firstName;
  String middleName;
  String lastName;
  String motherName;
  String birthdate;
  String nationalNumber;
  Gender gender;

  FillDataRequest({
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.motherName,
    required this.birthdate,
    required this.nationalNumber,
    required this.gender,
  });

  set setFirstName(String value) {
    firstName = value;
  }

  set setMiddleName(String value) {
    middleName = value;
  }

  set setLastName(String value) {
    lastName = value;
  }

  set setMotherName(String value) {
    motherName = value;
  }

  set setBirthdate(String value) {
    birthdate = value;
  }

  set setNationalNumber(String value) {
    nationalNumber = value;
  }

  set setGender(Gender value) {
    gender = value;
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'middle_name': middleName,
      'last_name': lastName,
      'mother_name': motherName,
      'birthdate': birthdate,
      'national_number': nationalNumber,
      'gender': gender.toString().split('.').last,
    };
  }
}
