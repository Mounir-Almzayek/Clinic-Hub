part of 'doctor_image_upload_bloc.dart';

abstract class DoctorImageUploadEvent extends Equatable {
  const DoctorImageUploadEvent();

  @override
  List<Object> get props => [];
}

class UploadDoctorImage extends DoctorImageUploadEvent {
  final String imagePath;
  final int doctorId;

  const UploadDoctorImage({
    required this.imagePath,
    required this.doctorId,
  });

  @override
  List<Object> get props => [imagePath, doctorId];
}
