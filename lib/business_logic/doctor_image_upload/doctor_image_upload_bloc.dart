import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:project1/data/repositories/doctor_image_upload_repository.dart';
part 'doctor_image_upload_event.dart';
part 'doctor_image_upload_state.dart';

class DoctorImageUploadBloc
    extends Bloc<DoctorImageUploadEvent, DoctorImageUploadState> {
  DoctorImageUploadBloc() : super(DoctorImageUploadInitial()) {
    on<UploadDoctorImage>(_onUploadDoctorImage);
  }

  Future<void> _onUploadDoctorImage(
    UploadDoctorImage event,
    Emitter<DoctorImageUploadState> emit,
  ) async {
    emit(DoctorImageUploadLoading());

    try {
      final response = await DoctorImageUploadRepository.uploadImage(
        imagePath: event.imagePath,
        doctorId: event.doctorId,
      );

      if (response.success == true) {
        emit(DoctorImageUploadSuccess());
      } else {
        emit(DoctorImageUploadFailure(
            response.error ?? 'Failed to upload image'));
      }
    } catch (error) {
      emit(DoctorImageUploadFailure(error.toString()));
    }
  }
}
