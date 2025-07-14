class AnalysisRequest {
  final String name;
  final String? imagePath;
  final String description;

  AnalysisRequest(
      {required this.name, this.imagePath, required this.description});

  AnalysisRequest copyWith(
      {String? name, String? imagePath, String? description}) {
    return AnalysisRequest(
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() => {
        'analysis_name': name,
        'description': description,
        if (imagePath != null && imagePath!.isNotEmpty)
          'analysis_image': imagePath,
      };
}
