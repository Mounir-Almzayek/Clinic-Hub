import 'package:project1/data/models/speciality_model.dart';

class DoctorInfo {
  final String id;
  final String imageUrl;
  final String nameAr;
  final String nameEn;
  final List<SpecialityModel> specialitys;
  final String bioAr;
  final String bioEn;
  final String workingHours; // ساعات العمل

  DoctorInfo({
    required this.id,
    required this.imageUrl,
    required this.nameAr,
    required this.nameEn,
    required this.specialitys,
    required this.bioAr,
    required this.bioEn,
    required this.workingHours,
  });
}
