import 'package:project1/data/models/patient_response.dart';

import '../datasources/network/api_request.dart';

class PatientInfoRepository {
  static Future<PatientResponse> getPatientInfo() async {
    final request = APIRequest(
      path: '/patients/info',
      method: HTTPMethod.get,
    );

    final response = await request.send();
    final data = response.data;
    print("+++++++++++");
    print(data["balance"]);
    print(PatientResponse.fromJson(data).balance);
    return PatientResponse.fromJson(data);
  }
}
