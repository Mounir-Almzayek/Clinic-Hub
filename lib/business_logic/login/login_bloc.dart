import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/data/models/login_response.dart';
import '../../app/enums/user_role.dart';
import '../../app/utils/async_runner.dart';
import '../../data/models/api_response.dart';
import '../../data/models/login_request.dart';
import '../../data/repositories/auth_remote_repository.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AsyncRunner<ApiResponse> loginRunner = AsyncRunner();

  LoginBloc()
      : super(
          LoginInitial(
            request: LoginRequest(
              phoneNumber: '',
              role: UserRole.patient,
            ),
          ),
        ) {
    on<SetPhoneNumber>(_onSetPhoneNumber);
    on<SetRole>(_onSetRole);
    on<SendLoginRequest>(_onSendLoginRequest);
    on<ResetState>((event, emit) {
      emit(
        LoginInitial(
          request: LoginRequest(
            phoneNumber: event.phoneNumber,
            role: event.role,
          ),
        ),
      );
    });
  }

  void _onSetPhoneNumber(SetPhoneNumber event, Emitter<LoginState> emit) {
    final currentState = state as LoginInitial;
    currentState.request.setPhoneNumber = event.phoneNumber;
    emit(LoginInitial(request: currentState.request));
  }

  void _onSetRole(SetRole event, Emitter<LoginState> emit) {
    final currentState = state as LoginInitial;
    currentState.request.setRole = event.role;
    emit(LoginInitial(request: currentState.request));
  }

  Future<void> _onSendLoginRequest(
      SendLoginRequest event, Emitter<LoginState> emit) async {
    await loginRunner.run(
      task: (_) async {
        return await AuthRemoteRepository.loginRequest(
          loginRequest: event.request,
        );
      },
      onStart: () {
        emit(LoginLoading());
      },
      onSuccess: (response) {
        LoginResponse loginResponse = LoginResponse.fromJson(response.data);
        if (loginResponse.check) {
          emit(LoginSuccess(
            phoneNumber: event.request.phoneNumber,
            role: event.request.role,
            message: response.message.toString(),
          ));
          return;
        } else {
          emit(LoginFailure(
            error: response.message.toString(),
          ));
        }
      },
      onError: (error) {
        emit(LoginFailure(
          error: error.toString(),
        ));
      },
    );
  }
}
