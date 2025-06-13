import '../../data/models/verification_request.dart';
import '../../data/models/verification_response.dart';

abstract class VerificationState {}

class VerificationInitial extends VerificationState {
  final VerificationRequest request;

  VerificationInitial({
    required this.request,
  });
}

class VerificationLoading extends VerificationState {}

class VerificationSuccess extends VerificationState {
  final String message;
  final VerificationResponse response;

  VerificationSuccess({
    required this.response,
    required this.message,
  });
}

class VerificationFailure extends VerificationState {
  final String error;

  VerificationFailure({
    required this.error,
  });
}
