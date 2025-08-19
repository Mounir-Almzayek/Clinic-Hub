import 'package:project1/data/models/api_response.dart';
import 'package:project1/data/models/medicine_response.dart';
import '../datasources/network/api_request.dart';

class DailyMedicalInfoRepository {
  static Future<List<MedicineResponse>> getDailyMedicine() async {
    final request = APIRequest(
      path: '/medicalInfo',
      method: HTTPMethod.get,
    );
    final response = await request.send();
    final List data = response.data["medicines"] as List;
    return data.map((json) => MedicineResponse.fromJson(json)).toList();
  }

  static Future<ApiResponse> confirmTaken({
    required int id,
  }) async {
    final request = APIRequest(
      path: '/confirmTaken',
      method: HTTPMethod.post,
      body: {"MedicineSchedules_id": id},
    );

    final response = await request.send();
    return response;
  }
}
