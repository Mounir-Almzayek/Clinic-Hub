
class VerificationResponse {
  final String token;
  final bool filledData;

  VerificationResponse({
    required this.token,
    required this.filledData,
  });

  factory VerificationResponse.fromJson(Map<String, dynamic> json) =>
      VerificationResponse(
        token: json['token'],
        filledData: json['filled_data'],
      );
}
