part of 'medicine_suggestion_bloc.dart';

enum MedicineSuggestionStatus {
  initial,
  loading,
  loaded,
  adding,
  added,
  failure
}

class MedicineSuggestionState extends Equatable {
  final List<MedicineSuggestionResponse> suggestions;
  final MedicineSuggestionStatus status;
  final String? error;

  const MedicineSuggestionState({
    this.suggestions = const [],
    this.status = MedicineSuggestionStatus.initial,
    this.error,
  });

  MedicineSuggestionState copyWith({
    List<MedicineSuggestionResponse>? suggestions,
    MedicineSuggestionStatus? status,
    String? error,
  }) {
    return MedicineSuggestionState(
      suggestions: suggestions ?? this.suggestions,
      status: status ?? this.status,
      error: error,
    );
  }

  @override
  List<Object?> get props => [suggestions, status, error];
}
