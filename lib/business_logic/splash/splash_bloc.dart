import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/enums/user_role.dart';
import '../../data/repositories/auth_local_repository.dart';
import '../../data/repositories/settings_local_repository.dart';
import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashInitial()) {
    on<SplashCheckStatus>(_onCheckStatus);
  }

  void _onCheckStatus(
      SplashCheckStatus event, Emitter<SplashState> emit) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final isFirstTime = SettingsLocalRepository.isAppOpenedForFirstTime();
    final token = AuthLocalRepository.retrieveToken();
    final isFilledData = AuthLocalRepository.isFilledData();
    final role = AuthLocalRepository.retrieveRole();

    if (isFirstTime) {
      SettingsLocalRepository.markAppAsOpened();
      emit(SplashFirstLaunch());
      return;
    }

    if (token.isEmpty) {
      emit(SplashUnregistered());
      return;
    }

    if (!isFilledData) {
      emit(SplashDataNeeded());
      return;
    }

    if (role == UserRole.doctor) {
      emit(SplashAppReadyAsDoctor());
    } else {
      emit(SplashAppReadyAsUser());
    }
  }
}
