import 'medicine_suggestion_response.dart';

class MedicineRequest {
  final MedicineSuggestionResponse medicine;
  final int doseCount;
  final int intervalHours;
  final String description;

  MedicineRequest({
    required this.medicine,
    required this.doseCount,
    required this.intervalHours,
    required this.description,
  });

  MedicineRequest copyWith({
    MedicineSuggestionResponse? medicine,
    int? doseCount,
    int? intervalHours,
    String? description,
  }) {
    return MedicineRequest(
      medicine: medicine ?? this.medicine,
      doseCount: doseCount ?? this.doseCount,
      intervalHours: intervalHours ?? this.intervalHours,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() => {
        'medicine_id': medicine.id,
        'quantity': doseCount,
        'rest_time': intervalHours,
        'description': description,
      };
}
