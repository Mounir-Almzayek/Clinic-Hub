class AnalysisRequest {
  final String name;
  final String? imagePath;

  AnalysisRequest({required this.name, this.imagePath});

  AnalysisRequest copyWith({String? name, String? imagePath}) {
    return AnalysisRequest(
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'imagePath': imagePath,
      };
}
