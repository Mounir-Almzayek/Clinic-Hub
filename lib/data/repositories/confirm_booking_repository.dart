import 'package:project1/data/models/api_response.dart';
import 'package:project1/data/models/booking_request.dart';
import '../datasources/network/api_request.dart';

class ConfirmBookingRepository {
  static Future<ApiResponse> confirmBooking(BookingRequest requestModel) async {
    final request = APIRequest(
      path: '/patient/book/apointment2',
      method: HTTPMethod.post,
      body: requestModel.toJson(),
    );

    final response = await request.send();
    return response;
  }
}
