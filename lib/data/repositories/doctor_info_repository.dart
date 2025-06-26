import 'package:project1/data/models/doctor_response.dart';
import '../datasources/network/api_request.dart';

class DoctorInfoRepository {
  static Future<DoctorResponse> getPatientInfo() async {
    final request = APIRequest(
      path: '/doctors/info',
      method: HTTPMethod.get,
    );

    final response = await request.send();
    final data = response.data;
    return DoctorResponse.fromJson(data);
  }
}
