abstract class HourEvent {}

class FetchAvailableHours extends HourEvent {
  final DateTime date;
  final String doctorId;
  FetchAvailableHours(this.date, this.doctorId);
}

class SelectHour extends HourEvent {
  final String hour;
  SelectHour(this.hour);
}
