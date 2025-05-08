abstract class BookingEvent {}
class ConfirmBooking extends BookingEvent {
  final DateTime day;
  final DateTime hour;
  ConfirmBooking({required this.day, required this.hour});
}