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
  final MedicineSuggestionStatus status;
  final List<MedicineSuggestionResponse> suggestions;
  final String? error;
  final MedicineSuggestionResponse? addedMedicine;

  const MedicineSuggestionState({
    this.status = MedicineSuggestionStatus.initial,
    this.suggestions = const [],
    this.error,
    this.addedMedicine,
  });

  MedicineSuggestionState copyWith({
    MedicineSuggestionStatus? status,
    List<MedicineSuggestionResponse>? suggestions,
    String? error,
    MedicineSuggestionResponse? addedMedicine,
  }) {
    return MedicineSuggestionState(
      status: status ?? this.status,
      suggestions: suggestions ?? this.suggestions,
      error: error ?? this.error,
      addedMedicine: addedMedicine ?? this.addedMedicine,
    );
  }

  @override
  List<Object?> get props => [status, suggestions, error, addedMedicine];
}
