class MedicineSuggestionResponse {
  final int id;
  final String name;

  MedicineSuggestionResponse({required this.id, required this.name});

  factory MedicineSuggestionResponse.fromJson(Map<String, dynamic> json) {
    return MedicineSuggestionResponse(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }
}
