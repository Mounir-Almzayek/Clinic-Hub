import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/styles/app_colors.dart';
import 'package:project1/app/styles/app_theme.dart';
import 'package:project1/data/repositories/settings_local_repository.dart';
import 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit()
      : super(
          ThemeState(
            isDark: SettingsLocalRepository.loadTheme(),
          ),
        ){
    AppColors.setDarkMode(state.isDark);
  }
  void changeTheme(bool isDark) {
    SettingsLocalRepository.storeTheme(isDark);
    AppColors.setDarkMode(isDark);
    emit(
      ThemeState(
        isDark: isDark,
      ),
    );
  }
}
