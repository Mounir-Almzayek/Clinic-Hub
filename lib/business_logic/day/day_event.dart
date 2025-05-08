abstract class DayEvent {}
class FetchAvailableDays extends DayEvent {
  final DateTime month;
  FetchAvailableDays(this.month);
}
class SelectDay extends DayEvent {
  final DateTime date;
  SelectDay(this.date);
}