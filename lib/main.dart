import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/styles/app_theme.dart';
import 'app/routes/app_pages.dart';
import 'app/service/firebase_service.dart';
import 'app/service/network_service.dart';
import 'app/service/storage_service.dart';
import 'data/repositories/settings_local_repository.dart';
import 'generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await StorageService.init();
  await FirebaseService.init();
  await NetworkService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: Pages.appRouter,
          theme: AppTheme.lightTheme,
          supportedLocales: S.delegate.supportedLocales,
          locale: SettingsLocalRepository.loadLanguage(),
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
        );
      },
    );
  }
}
