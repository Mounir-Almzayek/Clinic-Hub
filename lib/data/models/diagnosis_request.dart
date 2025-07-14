class DiagnosisRequest {
  final String name;
  final String type;
  final String description;

  DiagnosisRequest(
      {required this.name, required this.type, required this.description});

  DiagnosisRequest copyWith({String? name, String? type, String? description}) {
    return DiagnosisRequest(
      name: name ?? this.name,
      type: type ?? this.type,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() => {
        'diagnose_name': name,
        'diagnose_type': type,
        'description': description,
      };
}
