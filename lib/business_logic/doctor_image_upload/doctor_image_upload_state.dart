part of 'doctor_image_upload_bloc.dart';

abstract class DoctorImageUploadState extends Equatable {
  const DoctorImageUploadState();

  @override
  List<Object> get props => [];
}

class DoctorImageUploadInitial extends DoctorImageUploadState {}

class DoctorImageUploadLoading extends DoctorImageUploadState {}

class DoctorImageUploadSuccess extends DoctorImageUploadState {}

class DoctorImageUploadFailure extends DoctorImageUploadState {
  final String message;

  const DoctorImageUploadFailure(this.message);

  @override
  List<Object> get props => [message];
}
