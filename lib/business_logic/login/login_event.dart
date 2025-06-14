import '../../app/enums/user_role.dart';
import '../../data/models/login_request.dart';

abstract class LoginEvent {}

class SetPhoneNumber extends LoginEvent {
  final String phoneNumber;
  SetPhoneNumber(this.phoneNumber);
}

class SetRole extends LoginEvent {
  final UserRole role;
  SetRole(this.role);
}

class SendLoginRequest extends LoginEvent {
  final LoginRequest request;
  SendLoginRequest(this.request);
}

class ResetState extends LoginEvent {
  final String phoneNumber;
  final UserRole role;

  ResetState(this.phoneNumber, this.role);
}
