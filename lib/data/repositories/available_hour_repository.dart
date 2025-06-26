import 'package:project1/data/models/available_hour.dart';
import 'package:project1/data/models/booking_request.dart';
import '../datasources/network/api_request.dart';
import 'package:dio/dio.dart';

class AvailableHourRepository {
  static Future<List<AvailableHour>> getAvailableHours(
      BookingRequest requestModel,
      {CancelToken? cancelToken}) async {
    final request = APIRequest(
      path: '/patient/book/apointment1',
      method: HTTPMethod.post,
      body: requestModel.toJson(),
    );

    final response = await request.send(cancelToken: cancelToken);
    final List data = response.data['available_slots'] as List;
    return data.map((json) => AvailableHour.fromJson(json)).toList();
  }
}
