class LoginResponse {
  final String phone;
  final int expiresIn;
  final bool check;

  LoginResponse({
    required this.phone,
    required this.expiresIn,
    required this.check,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      phone: json['phone'] as String,
      expiresIn: json['expires_in'] as int,
      check: json['check'].toString().toLowerCase() == 'true',
    );
  }
}