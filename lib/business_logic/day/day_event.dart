abstract class DayEvent {}

class FetchAvailableDays extends DayEvent {
  final DateTime month;
  final String doctorId;
  FetchAvailableDays(this.month, this.doctorId);
}

class SelectDay extends DayEvent {
  final DateTime date;
  SelectDay(this.date);
}
