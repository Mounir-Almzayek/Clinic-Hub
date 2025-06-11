import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/service/firebase_service.dart';
import '../../app/enums/user_role.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/verification_request.dart';
import '../../data/models/verification_response.dart';
import '../../data/repositories/auth_remote_repository.dart';
import '../../data/repositories/auth_local_repository.dart';
import 'verification_event.dart';
import 'verification_state.dart';

class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
  final AsyncRunner<VerificationResponse> verificationRunner = AsyncRunner();

  VerificationBloc()
      : super(VerificationInitial(
          request: VerificationRequest(
            phoneNumber: '',
            role: UserRole.user,
            fcmToken: FirebaseService.fcmToken.toString(),
            otpCode: '',
          ),
        )) {
    on<SetOtpCode>(_onSetOtpCode);
    on<SetPhoneNumber>(_onSetPhoneNumber);
    on<SetRole>(_onSetRole);
    on<SendVerificationRequest>(_onSendVerificationRequest);
    on<ResetState>((event, emit) {
      emit(
        VerificationInitial(
          request: VerificationRequest(
            phoneNumber: event.phoneNumber,
            otpCode: '',
            role: event.role,
            fcmToken: '',
          ),
        ),
      );
    });
  }

  bool isValidOtp(String otp) {
    return otp.length == 4;
  }

  void _onSetOtpCode(SetOtpCode event, Emitter<VerificationState> emit) {
    final currentState = state as VerificationInitial;
    currentState.request.setOtpCode = event.otpCode;
    emit(VerificationInitial(request: currentState.request));
  }

  void _onSetPhoneNumber(
      SetPhoneNumber event, Emitter<VerificationState> emit) {
    final currentState = state as VerificationInitial;
    currentState.request.setPhoneNumber = event.phoneNumber;
    emit(VerificationInitial(request: currentState.request));
  }

  void _onSetRole(SetRole event, Emitter<VerificationState> emit) {
    final currentState = state as VerificationInitial;
    currentState.request.setRole = event.role;
    emit(VerificationInitial(request: currentState.request));
  }

  Future<void> _onSendVerificationRequest(
      SendVerificationRequest event, Emitter<VerificationState> emit) async {
    await verificationRunner.run(
      task: (_) async {
        return await AuthRemoteRepository.verifyUser(
          verifyUserRequest: event.request,
        );
      },
      onStart: () {
        emit(VerificationLoading());
      },
      onSuccess: (response) async {
        // Save token, role and user data requirement status
        await AuthLocalRepository.saveToken(response.token);
        await AuthLocalRepository.saveRole(response.role);
        await AuthLocalRepository.setFilledData(
            response.filledData
        );

        emit(VerificationSuccess(response));
      },
      onError: (error) {
        emit(VerificationFailure(error.toString()));
      },
    );
  }
}
