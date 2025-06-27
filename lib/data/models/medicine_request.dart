class MedicineRequest {
  final String name;
  final int doseCount;
  final int intervalHours;

  MedicineRequest({
    required this.name,
    required this.doseCount,
    required this.intervalHours,
  });

  MedicineRequest copyWith({String? name, int? doseCount, int? intervalHours}) {
    return MedicineRequest(
      name: name ?? this.name,
      doseCount: doseCount ?? this.doseCount,
      intervalHours: intervalHours ?? this.intervalHours,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'doseCount': doseCount,
        'intervalHours': intervalHours,
      };
}
