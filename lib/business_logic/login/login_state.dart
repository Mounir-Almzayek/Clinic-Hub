import '../../app/enums/user_role.dart';
import '../../data/models/login_request.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {
  final LoginRequest request;

  LoginInitial({
    required this.request,
  });
}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String message;
  final String phoneNumber;
  final UserRole role;

  LoginSuccess({
    required this.phoneNumber,
    required this.role,
    required this.message,
  });
}

class LoginFailure extends LoginState {
  final String error;

  LoginFailure({
    required this.error,
  });
}

class LoginUnauthorized extends LoginState {
  LoginUnauthorized();
}
