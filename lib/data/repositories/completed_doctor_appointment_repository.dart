import 'package:project1/data/datasources/network/api_request.dart';
import 'package:project1/data/models/appointment_response.dart';

class CompletedDoctorAppointmentRepository {

  static Future<List<AppointmentResponse>> getAppointments({
    required int page,
  }) async {
    final request = APIRequest(
      path: '/archive/doctor/show_finished_appointments?page=$page',
      method: HTTPMethod.get,
    );

    final response = await request.send();
    final List data = response.data as List;
    return data.map((json) => AppointmentResponse.fromJson(json)).toList();
  } 
}
