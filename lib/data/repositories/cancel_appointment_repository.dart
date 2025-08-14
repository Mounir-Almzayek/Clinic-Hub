import 'package:project1/data/models/api_response.dart';
import 'package:project1/data/datasources/network/api_request.dart';

class CancelAppointmentRepository {
  static Future<ApiResponse> cancelAppointment({
    required int appointmentId,
  }) async {
    final request = APIRequest(
      path: '/appointments/cancel',
      method: HTTPMethod.post,
      body: {
        'appointment_id': appointmentId,
      },
    );
    final response = await request.send();
    return response;
  }
}
