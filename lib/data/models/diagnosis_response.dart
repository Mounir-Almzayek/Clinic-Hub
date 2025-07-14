class DiagnosisResponse {
  final String name;
  final String? status;

  DiagnosisResponse({
    required this.name,
    required this.status,
  });
  factory DiagnosisResponse.fromJson(Map<String, dynamic> json) =>
      DiagnosisResponse(name: json["name"], status: json["type"]);
}
