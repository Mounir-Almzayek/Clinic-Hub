import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/auth_local_repository.dart';
import '../../data/repositories/settings_local_repository.dart';
import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashInitial()) {
    on<SplashCheckStatus>(_onCheckStatus);
  }

  void _onCheckStatus(SplashCheckStatus event, Emitter<SplashState> emit) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final isFirstTime = SettingsLocalRepository.isAppOpenedForFirstTime();
    final token = AuthLocalRepository.retrieveToken();
    final isDataRequired = AuthLocalRepository.isUserDataRequired();

    if (isFirstTime) {
      SettingsLocalRepository.markAppAsOpened();
      emit(SplashFirstLaunch());
      return;
    }

    if (token.isEmpty) {
      emit(SplashUnregistered());
      return;
    }

    if (isDataRequired) {
      emit(SplashDataNeeded());
      return;
    }

    emit(SplashAppReady());
  }
}