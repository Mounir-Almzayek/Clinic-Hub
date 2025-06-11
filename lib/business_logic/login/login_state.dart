import '../../app/enums/user_role.dart';
import '../../data/models/login_request.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {
  final LoginRequest request;
  LoginInitial({required this.request});
}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String phoneNumber;
  final UserRole role;
  LoginSuccess(this.phoneNumber, this.role);
}

class LoginFailure extends LoginState {
  final String message;
  LoginFailure(this.message);
}
