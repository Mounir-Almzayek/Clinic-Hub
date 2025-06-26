import 'package:project1/data/models/speciality_response.dart';
import '../datasources/network/api_request.dart';

class SpecialityRepository {
  static Future<List<SpecialityResponse>> getSpecialities() async {
    final request = APIRequest(
      path: '/getAllSpecializations',
      method: HTTPMethod.get,
    );

    final response = await request.send();
    final List data = response.data as List;
    return data.map((json) => SpecialityResponse.fromJson(json)).toList();
  }
}
