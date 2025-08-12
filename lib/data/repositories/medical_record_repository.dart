import 'package:project1/data/models/medical_record_response.dart';
import '../datasources/network/api_request.dart';

class MedicalRecordRepository {
  static Future<MedicalRecordResponse> getMedicalRecord(String id) async {
    final request = APIRequest(
      path: '/report/$id',
      method: HTTPMethod.get,
    );

    final response = await request.send();
    final data = response.data as Map<String, dynamic>;
    return MedicalRecordResponse.fromJson(data);
  }
}
