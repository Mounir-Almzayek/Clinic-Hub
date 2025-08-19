import 'package:project1/data/models/medicine_response.dart';

abstract class MedicationEvent {}

class FetchMedication extends MedicationEvent {}

class ScheduleMedicationNotification extends MedicationEvent {
  final MedicineResponse medicine;
 final String scheduledTime; 

  ScheduleMedicationNotification({
    required this.medicine,
    required this.scheduledTime,
  });
}