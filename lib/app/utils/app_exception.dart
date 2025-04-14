
abstract class AppException implements Exception {
  final int statusCode;
  final String errorCode;
  final String message;

  AppException({
    required this.statusCode,
    required this.errorCode,
    required this.message,
  });

  @override
  String toString() {
    return '''
📌 Status Code: $statusCode
🔖 Error Code: $errorCode
📝 Message: $message
''';
  }
}

class FetchDataException extends AppException {
  FetchDataException({
    required super.statusCode,
    required super.errorCode,
    required super.message,
  });
}

class BadRequestException extends AppException {
  BadRequestException({
    required super.statusCode,
    required super.errorCode,
    required super.message,
  });
}

class UnauthorisedException extends AppException {
  UnauthorisedException({
    required super.statusCode,
    required super.errorCode,
    required super.message,
  });
}

class ForbiddenException extends AppException {
  ForbiddenException({
    required super.statusCode,
    required super.errorCode,
    required super.message,
  });
}

class NotFoundException extends AppException {
  NotFoundException({
    required super.statusCode,
    required super.errorCode,
    required super.message,
  });
}

class MethodNotAllowedException extends AppException {
  MethodNotAllowedException({
    required super.statusCode,
    required super.errorCode,
    required super.message,
  });
}

class UnprocessableEntityException extends AppException {
  UnprocessableEntityException({
    required super.statusCode,
    required super.errorCode,
    required super.message,
  });
}

class TooManyRequestsException extends AppException{
  TooManyRequestsException({
    required super.statusCode,
    required super.errorCode,
    required super.message,
  });
}

class TimeOutException extends AppException {
  TimeOutException({
    required super.statusCode,
    required super.errorCode,
    required super.message,
  });
}