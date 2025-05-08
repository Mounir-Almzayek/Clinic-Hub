import '../../data/models/available_day.dart';

abstract class DayState {}
class DayInitial extends DayState {}
class DayLoading extends DayState {}
class DayLoaded extends DayState {
  final List<AvailableDay> days;
  DayLoaded(this.days);
}
class DayError extends DayState {
  final String message;
  DayError(this.message);
}