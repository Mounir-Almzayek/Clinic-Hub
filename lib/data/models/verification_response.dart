import '../../app/enums/user_role.dart';

class VerificationResponse {
  final UserRole role;
  final String token;
  final bool filledData;

  VerificationResponse({
    required this.role,
    required this.token,
    required this.filledData,
  });

  factory VerificationResponse.fromJson(Map<String, dynamic> json) =>
      VerificationResponse(
        role: json['role'],
        token: json['token'],
        filledData: json['filled_data'],
      );
}
