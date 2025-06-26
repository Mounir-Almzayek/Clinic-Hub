import 'dart:convert';

class ApiResponse {
  bool? success;
  String? message;
  dynamic data;
  String? error;

  ApiResponse({
    this.success,
    this.message,
    this.data,
    this.error,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: _parseData(json['data']),
      error: json['error'] as String?,
    );
  }

  static dynamic _parseData(dynamic data) {
    if (data == null) {
      return null;
    } else if (data is Map<String, dynamic>) {
      return data;
    } else if (data is List) {
      return data.map((item) => item as Map<String, dynamic>).toList();
    }
  }

  Map<String, dynamic> toJson() => {
        "status": success,
        "message": message,
        "data": data,
        "error": error,
      };

  String toRawJson() => json.encode(toJson());
}
