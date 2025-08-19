import 'package:project1/data/models/medicine_response.dart';

abstract class MedicationState {}

class MedicationInitial extends MedicationState {}

class MedicationLoading extends MedicationState {
  final List<MedicineResponse> med;
  MedicationLoading(this.med);
}

class MedicationLoaded extends MedicationState {
  final List<MedicineResponse> med;
  MedicationLoaded(this.med);
}

class MedicationError extends MedicationState {
  final String message;
  MedicationError(this.message);
}