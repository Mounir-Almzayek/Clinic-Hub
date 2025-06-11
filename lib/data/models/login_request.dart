import '../../app/enums/user_role.dart';

class LoginRequest {
  String phoneNumber;
  UserRole role;

  LoginRequest({
    required this.phoneNumber,
    required this.role,
  });

  set setPhoneNumber(String value) {
    phoneNumber = value;
  }

  set setRole(UserRole value) {
    role = value;
  }

  Map<String, dynamic> toJson() {
    return {
      'number': phoneNumber,
      'role': role.toString(),
    };
  }
}
