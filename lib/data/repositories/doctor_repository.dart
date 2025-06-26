import 'package:project1/data/models/doctors_response.dart';
import '../datasources/network/api_request.dart';

class DoctorRepository {
  static Future<List<DoctorsResponse>> getDoctors(
      {required int specialityId}) async {
    final request = APIRequest(
      path: '/doctors/by_specialization/$specialityId',
      method: HTTPMethod.get,
    );

    final response = await request.send();
    final List data = response.data as List;
    return data.map((json) => DoctorsResponse.fromJson(json)).toList();
  }
}
