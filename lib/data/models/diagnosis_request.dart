class DiagnosisRequest {
  final String name;
  final String type;

  DiagnosisRequest({required this.name, required this.type});

  DiagnosisRequest copyWith({String? name, String? type}) {
    return DiagnosisRequest(
      name: name ?? this.name,
      type: type ?? this.type,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'type': type,
      };
}
