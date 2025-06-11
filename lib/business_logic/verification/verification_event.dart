import '../../app/enums/user_role.dart';
import '../../data/models/verification_request.dart';

abstract class VerificationEvent {}

class SetOtpCode extends VerificationEvent {
  final String otpCode;
  SetOtpCode(this.otpCode);
}

class SetPhoneNumber extends VerificationEvent {
  final String phoneNumber;
  SetPhoneNumber(this.phoneNumber);
}

class SetRole extends VerificationEvent {
  final UserRole role;
  SetRole(this.role);
}

class SendVerificationRequest extends VerificationEvent {
  final VerificationRequest request;
  SendVerificationRequest(this.request);
}

class VerifyOTP extends VerificationEvent {
  final String otpCode;
  VerifyOTP(this.otpCode);
}

class ResetState extends VerificationEvent {
  final String phoneNumber;
  final UserRole role;

  ResetState(this.phoneNumber, this.role);
}
