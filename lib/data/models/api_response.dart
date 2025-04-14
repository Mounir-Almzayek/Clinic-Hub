import 'dart:convert';

class ApiResponse {
  String? status;
  String? message;
  dynamic data;
  String? error;

  ApiResponse({
    this.status,
    this.message,
    this.data,
    this.error,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      status: json['status'] as String?,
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
        "status": status,
        "message": message,
        "data": data,
        "error": error,
      };

  String toRawJson() => json.encode(toJson());
}
