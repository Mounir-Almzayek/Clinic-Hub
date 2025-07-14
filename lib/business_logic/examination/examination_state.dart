part of 'examination_bloc.dart';

enum ExaminationStatus { initial, loading, success, failure }

class ExaminationState extends Equatable {
  final ExaminationRequest examination;
  final ExaminationStatus status;
  final String? errorMessage;

  const ExaminationState({
    required this.examination,
    required this.status,
    this.errorMessage,
  });

  ExaminationState copyWith({
    ExaminationRequest? examination,
    ExaminationStatus? status,
    String? errorMessage,
  }) {
    return ExaminationState(
      examination: examination ?? this.examination,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [examination, status, errorMessage];
}
