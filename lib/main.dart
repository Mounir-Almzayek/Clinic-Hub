import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:project1/app/service/firebase_service.dart';
import 'package:project1/app/service/network_service.dart';
import 'package:project1/app/service/storage_service.dart';
import 'package:project1/app/styles/app_theme.dart';
import 'package:project1/business_logic/theme/theme_cubit.dart';
import 'package:project1/business_logic/theme/theme_state.dart';
import 'package:project1/generated/l10n.dart';
import 'package:project1/app/routes/app_pages.dart';
import 'package:project1/app/routes/app_routes.dart';
import 'app/service/local_notification_service.dart';
import 'business_logic/language/language_cubit.dart';
import 'business_logic/language/language_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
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
        Future.microtask(() {
          FirebaseService.init(context);
          LocalNotificationService.initialize(context);
        });
        return MultiBlocProvider(
          providers: [
            BlocProvider<LanguageCubit>(
              create: (_) => LanguageCubit(),
            ),
            BlocProvider<ThemeCubit>(
              create: (_) => ThemeCubit(),
            ),
          ],
          child: BlocListener<LanguageCubit, LanguageState>(
            listenWhen: (prev, curr) => prev.locale != curr.locale,
            listener: (context, state) {
              Pages.appRouter.go(Routes.splashPath);
            },
            child: BlocListener<ThemeCubit, ThemeState>(
              listenWhen: (prev, curr) => prev.isDark != curr.isDark,
              listener: (context, state) {
                Pages.appRouter.go(Routes.splashPath);
              },
              child: BlocBuilder<LanguageCubit, LanguageState>(
                builder: (context, langState) {
                  return BlocBuilder<ThemeCubit, ThemeState>(
                    builder: (context, themeState) {
                      return MaterialApp.router(
                        debugShowCheckedModeBanner: false,
                        routerConfig: Pages.appRouter,
                        theme: AppTheme.lightTheme,
                        locale: langState.locale,
                        supportedLocales: S.delegate.supportedLocales,
                        localizationsDelegates: const [
                          S.delegate,
                          GlobalMaterialLocalizations.delegate,
                          GlobalWidgetsLocalizations.delegate,
                          GlobalCupertinoLocalizations.delegate,
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
