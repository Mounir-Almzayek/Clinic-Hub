import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/data/models/api_response.dart';
import 'package:project1/data/repositories/auth_local_repository.dart';
import '../../app/utils/async_runner.dart';
import '../../data/repositories/auth_remote_repository.dart';
import 'logout_event.dart';
import 'logout_state.dart';

class LogoutBloc extends Bloc<LogoutEvent, LogoutState> {
  final AsyncRunner<ApiResponse> logoutRunner = AsyncRunner();

  LogoutBloc() : super(LogoutInitial()) {
    on<SendLogoutRequest>(_onSendLogoutRequest);
    on<ResetState>((event, emit) {
      emit(LogoutInitial());
    });
  }

  Future<void> _onSendLogoutRequest(
      SendLogoutRequest event, Emitter<LogoutState> emit) async {
    await logoutRunner.run(
      task: (_) async {
        return await AuthRemoteRepository.logout();
      },
      onStart: () {
        emit(LogoutLoading());
      },
      onSuccess: (_) {
        // First clear local data
        AuthLocalRepository.clearAuthData();

        emit(LogoutSuccess());
      },
      onError: (error) {
        emit(LogoutFailure(error.toString()));
      },
    );
  }
}