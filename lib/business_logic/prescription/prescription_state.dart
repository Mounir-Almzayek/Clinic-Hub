part of 'prescription_bloc.dart';

enum PrescriptionStatus { initial, loading, success, failure }

class PrescriptionState extends Equatable {
  final PrescriptionRequest prescription;
  final PrescriptionStatus status;

  const PrescriptionState({
    required this.prescription,
    required this.status,
  });

  PrescriptionState copyWith({
    PrescriptionRequest? prescription,
    PrescriptionStatus? status,
  }) {
    return PrescriptionState(
      prescription: prescription ?? this.prescription,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [prescription, status];
}
