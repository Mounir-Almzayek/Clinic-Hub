import 'package:project1/data/models/examination_request.dart';
import '../datasources/network/api_request.dart';
import '../../app/utils/file_helper.dart';
import '../models/api_response.dart';

class ExaminationRepository {
  static Future<ApiResponse> addExamination(
      ExaminationRequest examinationRequest) async {
    List<Map<String, dynamic>> analyses = [];
    for (final analysis in examinationRequest.analyses) {
      final Map<String, dynamic> map = {
        'analysis_name': analysis.name,
        'description': analysis.description,
      };
      if (analysis.imagePath != null && analysis.imagePath!.isNotEmpty) {
        map['analysis_image'] =
            await FileHelper.getMultipartFileFromPath(analysis.imagePath!);
      }
      analyses.add(map);
    }

    final Map<String, dynamic> body = {
      'diagnoses': examinationRequest.diagnoses.map((d) => d.toJson()).toList(),
      'analysiss': analyses,
      'medicines': examinationRequest.medicines.map((m) => m.toJson()).toList(),
    };
    if (examinationRequest.sessionId != null) {
      body['appointment_id'] = examinationRequest.sessionId;

      print("DEBUG: Sending appointment_id: ${examinationRequest.sessionId}");
      print("DEBUG: Full body: $body");

      final request = APIRequest(
        path: '/examination/add_examination_by_apointment_id',
        method: HTTPMethod.post,
        body: body,
        bodyType: BodyType.formData,
      );
      return await request.send();
    } else {
      body['patient_id'] = examinationRequest.patientId;

      final request = APIRequest(
        path: '/examination/add_examination',
        method: HTTPMethod.post,
        body: body,
        bodyType: BodyType.formData,
      );
      return await request.send();
    }
  }
}
