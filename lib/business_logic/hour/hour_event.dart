abstract class HourEvent {}
class FetchAvailableHours extends HourEvent {
  final DateTime date;
  FetchAvailableHours(this.date);
}
class SelectHour extends HourEvent {
  final DateTime hour;
  SelectHour(this.hour);
}