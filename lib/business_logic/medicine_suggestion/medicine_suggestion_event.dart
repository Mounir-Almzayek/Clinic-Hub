part of 'medicine_suggestion_bloc.dart';

abstract class MedicineSuggestionEvent extends Equatable {
  const MedicineSuggestionEvent();
  @override
  List<Object?> get props => [];
}

class MedicineSuggestionQueryChanged extends MedicineSuggestionEvent {
  final String query;
  const MedicineSuggestionQueryChanged(this.query);
  @override
  List<Object?> get props => [query];
}

class MedicineSuggestionAddRequested extends MedicineSuggestionEvent {
  final String name;
  const MedicineSuggestionAddRequested(this.name);
  @override
  List<Object?> get props => [name];
}
