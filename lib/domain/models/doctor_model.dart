class DoctorModel {
  final String id;
  final String name;
  final String specialization;
  final String image;
  final String workingHours; // ساعات العمل

  DoctorModel({
    required this.id,
    required this.name,
    required this.specialization,
    required this.image,
    required this.workingHours,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'] as String,
      name: json['name'] as String,
      specialization: json['specialization'] as String,
      image: json['image'] as String,
      workingHours: json['working_hours'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialization': specialization,
      'image': image,
      'working_hours': workingHours,
    };
  }
}
