import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/service/firebase_service.dart';
import '../../app/enums/user_role.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/api_response.dart';
import '../../data/models/verification_request.dart';
import '../../data/models/verification_response.dart';
import '../../data/repositories/auth_remote_repository.dart';
import '../../data/repositories/auth_local_repository.dart';
import 'verification_event.dart';
import 'verification_state.dart';

class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
  final AsyncRunner<ApiResponse> verificationRunner = AsyncRunner();

  VerificationBloc()
      : super(
          VerificationInitial(
            request: VerificationRequest(
              phoneNumber: '',
              role: UserRole.user,
              fcmToken: FirebaseService.fcmToken.toString(),
              otpCode: '',
            ),
          ),
        ) {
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
    emit(VerificationInitial(
      request: currentState.request,
    ));
  }

  void _onSetPhoneNumber(
      SetPhoneNumber event, Emitter<VerificationState> emit) {
    final currentState = state as VerificationInitial;
    currentState.request.setPhoneNumber = event.phoneNumber;
    emit(VerificationInitial(
      request: currentState.request,
    ));
  }

  void _onSetRole(SetRole event, Emitter<VerificationState> emit) {
    final currentState = state as VerificationInitial;
    currentState.request.setRole = event.role;
    emit(VerificationInitial(
      request: currentState.request,
    ));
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
        VerificationResponse verificationResponse =
            VerificationResponse.fromJson(response.data);

        // Save token, role and user data requirement status
        await AuthLocalRepository.saveToken(
          verificationResponse.token,
        );
        await AuthLocalRepository.saveRole(
          event.request.role,
        );
        await AuthLocalRepository.setFilledData(
          verificationResponse.filledData,
        );

        emit(VerificationSuccess(
          response: verificationResponse,
          message: response.message.toString(),
        ));
      },
      onError: (error) {
        emit(VerificationFailure(error: error.toString()));
      },
    );
  }
}