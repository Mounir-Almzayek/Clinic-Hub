import '../../app/enums/user_role.dart';

class VerificationRequest {
  String phoneNumber;
  UserRole role;
  String fcmToken;
  String otpCode;

  VerificationRequest({
    required this.phoneNumber,
    required this.role,
    required this.fcmToken,
    required this.otpCode,
  });

  set setPhoneNumber(String value) {
    phoneNumber = value;
  }

  set setRole(UserRole value) {
    role = value;
  }

  set setFcmToken(String value) {
    fcmToken = value;
  }

  set setOtpCode(String value) {
    otpCode = value;
  }

  Map<String, dynamic> toJson() {
    return {
      'number': phoneNumber,
      'role': role.toString(),
      'otp': otpCode,
      'fcm': fcmToken,
    };
  }
}
