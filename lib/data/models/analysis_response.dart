class AnalysisResponse {
  final String name;
  final String imagePath;

  AnalysisResponse({required this.name, required this.imagePath});
  factory AnalysisResponse.fromJson(Map<String, dynamic> json) =>
      AnalysisResponse(
        name: json["name"],
        imagePath: json["image_path"],
      );
}
