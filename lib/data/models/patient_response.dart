class PatientResponse {
  int id;
  int? patientId;
  String firstName;
  String middleName;
  String lastName;
  String number;
  String motherName;
  String birthdate;
  String nationalNumber;
  String gender;
  int? dailyDosesNumber;
  int? takenDoses;
  int? balance;

  PatientResponse({
    required this.id,
    this.patientId,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.number,
    required this.motherName,
    required this.birthdate,
    required this.nationalNumber,
    required this.gender,
    this.dailyDosesNumber,
    this.takenDoses,
    this.balance,
  });

  factory PatientResponse.fromJson(Map<String, dynamic> json) =>
      PatientResponse(
        id: json["id"],
        patientId: json["patient_id"],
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
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'middle_name': middleName,
      'last_name': lastName,
      'number': number,
      'mother_name': motherName,
      'birthdate': birthdate,
      'national_number': nationalNumber,
      'gender': gender,
      'daily_doses_number': dailyDosesNumber,
      'taken_doses': takenDoses.toString().split('.').last,
      'balance': balance,
    };
  }

  String getName() {
    String name = "$firstName $lastName";
    return name;
  }

  String getfullName() {
    String fullName = "$firstName $middleName $lastName";
    return fullName;
  }

  int getAge() {
    try {
      DateTime birthDate = DateTime.parse(birthdate);
      DateTime today = DateTime.now();
      int age = today.year - birthDate.year;
      if (today.month < birthDate.month ||
          (today.month == birthDate.month && today.day < birthDate.day)) {
        age--;
      }
      return age;
    } catch (e) {
      return -1;
    }
  }

  double percentage() {
    double percentage;
    if (dailyDosesNumber == null || dailyDosesNumber == null) {
      return 1.0;
    } else {
      percentage = (takenDoses! / dailyDosesNumber!) * 100;
      return percentage;
    }
  }
}
