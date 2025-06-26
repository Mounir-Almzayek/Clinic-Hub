import '../../data/models/booking_request.dart';

abstract class BookingEvent {}

class ConfirmBooking extends BookingEvent {
  final BookingRequest request;
  ConfirmBooking({required this.request});
}
