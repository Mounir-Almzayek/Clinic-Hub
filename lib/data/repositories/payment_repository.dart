import '../datasources/network/api_request.dart';
import '../models/api_response.dart';

class PaymentRepository {
  static Future<ApiResponse> payAppointment({
    required int appointmentId,
  }) async {
    final request = APIRequest(
      path: '/appointments/$appointmentId/pay',
      method: HTTPMethod.post,
    );

    return await request.send();
  }
}
