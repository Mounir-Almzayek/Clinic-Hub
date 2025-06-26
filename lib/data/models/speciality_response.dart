class SpecialityResponse {
  final String id;
  final String name;
  final String iconUrl;
  bool isSelected = false;

  SpecialityResponse({
    required this.id,
    required this.name,
    required this.iconUrl,
  });

  factory SpecialityResponse.fromJson(Map<String, dynamic> json) {
    return SpecialityResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      iconUrl: json['iconUrl'] as String,
    );
  }

  void toggle() {
    if (isSelected) {
      isSelected = false;
    } else {
      isSelected = true;
    }
  }
}
