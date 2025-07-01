import 'package:flutter_bloc/flutter_bloc.dart';
import '../../app/enums/app_language.dart';
import '../../data/repositories/settings_local_repository.dart';
import 'language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(LanguageState(SettingsLocalRepository.loadLanguage()));

  void changeLanguage(AppLanguage appLanguage) {
    SettingsLocalRepository.storeLanguage(appLanguage.locale);
    emit(LanguageState(appLanguage.locale));
  }
}
