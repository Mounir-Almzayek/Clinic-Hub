import '../../data/models/available_hour.dart';

abstract class HourState {}
class HourInitial extends HourState {}
class HourLoading extends HourState {}
class HourLoaded extends HourState {
  final List<AvailableHour> hours;
  HourLoaded(this.hours);
}
class HourError extends HourState {
  final String message;
  HourError(this.message);
}