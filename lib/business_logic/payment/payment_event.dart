abstract class PaymentEvent {}

class PayAppointment extends PaymentEvent {
  final int appointmentId;

  PayAppointment({required this.appointmentId});
}
