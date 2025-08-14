import 'package:dio/dio.dart';
import 'package:project1/data/models/api_response.dart';
import 'package:project1/data/datasources/network/api_request.dart';

class DoctorImageUploadRepository {
  static Future<ApiResponse> uploadImage({
    required String imagePath,
    required int doctorId,
  }) async {
    final fileName = imagePath.split('/').last.split('\\').last;

    final request = APIRequest(
      path: '/doctor/upload-image',
      method: HTTPMethod.post,
      additionalHeaders: const {
        'Content-Type': 'multipart/form-data',
      },
      body: {
        'doctor_id': doctorId,
        'image': await MultipartFile.fromFile(
          imagePath,
          filename: fileName,
        ),
      },
      bodyType: BodyType.formData,
    );

    final response = await request.send();
    return response;
  }
}
