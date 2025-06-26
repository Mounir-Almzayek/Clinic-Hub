import '../../data/models/api_response.dart';

abstract class BookingState {}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingSuccess extends BookingState {
  final ApiResponse response;
  BookingSuccess(this.response);
}

class BookingFailure extends BookingState {
  final String message;
  BookingFailure(this.message);
}
