import 'package:project1/data/models/available_day.dart';
import 'package:project1/data/models/booking_request.dart';
import '../datasources/network/api_request.dart';
import 'package:dio/dio.dart';

class AvailableDayRepository {
  static Future<List<AvailableDay>> getAvailableDays(
      BookingRequest requestModel,
      {CancelToken? cancelToken}) async {
    final request = APIRequest(
      path: '/patient/book/apointment',
      method: HTTPMethod.post,
      body: requestModel.toJson(),
    );

    final response = await request.send(cancelToken: cancelToken);
    final List data = response.data['available_day'] as List;
    return data.map((json) => AvailableDay.fromJson(json)).toList();
  }
}
