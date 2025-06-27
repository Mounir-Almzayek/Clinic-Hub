class MedicineSuggestionResponse {
  final String id;
  final String name;

  MedicineSuggestionResponse({required this.id, required this.name});

  factory MedicineSuggestionResponse.fromJson(Map<String, dynamic> json) {
    return MedicineSuggestionResponse(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }
}
