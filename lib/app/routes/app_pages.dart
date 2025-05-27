import 'package:go_router/go_router.dart';
import 'package:project1/data/models/doctor_info.dart';
import 'package:project1/presentation/pages/onboarding/onboarding_screen.dart';
import 'package:project1/presentation/pages/medicalRecord/medical_record_screen.dart';
import '../../presentation/pages/book/book_page.dart';
import '../../presentation/pages/dashboard/dash_board_page.dart';
import '../../presentation/pages/fill_data/fill_data_screen.dart';
import '../../presentation/pages/login/login_screen.dart';
import '../../presentation/pages/splash/splash_page.dart';
import 'app_routes.dart';

class Pages {
  static final GoRouter appRouter = GoRouter(
    initialLocation: Routes.splashPath,
    routes: [
      GoRoute(
        path: Routes.splashPath,
        name: Routes.splash,
        builder: (context, state) {
          return SplashPage();
        },
      ),

      GoRoute(
        path: Routes.loginPath,
        name: Routes.login,
        builder: (context, state) {
          return LoginSwitcher();
        },
      ),
      GoRoute(
        path: Routes.fillDataPath,
        name: Routes.fillData,
        builder: (context, state) {
          return FieldDataScreen();
        },
      ),

      GoRoute(
        path: Routes.onboardingPath,
        name: Routes.onboarding,
        builder: (context, state) {
          return OnboardingScreen();
        },
      ),

      GoRoute(
        path: Routes.homePath,
        name: Routes.home,
        builder: (context, state) {
          return DashBoardPage();
        },
      ),

      GoRoute(
        path: Routes.bookingPath,
        name: Routes.booking,
        builder: (context, state) {
          final extraData = state.extra as DoctorInfo;
          return BookPage(
            doctorInfo: extraData,
          );
        },
      ),

      GoRoute(
        path: Routes.medicalRecordPath,
        name: Routes.medicalRecord,
        builder: (context, state) {
          return MedicalRecordScreen();
        },
      ),

      // GoRoute(
      //   path: Routes.verifyPath,
      //   name: Routes.verify,
      //   builder: (context, state) {
      //     final extraData = state.extra;
      //     return VerifyScreen(extraData: extraData);
      //   },
      // ),
      //
      // GoRoute(
      //   path: Routes.requireDataPath,
      //   name: Routes.requireData,
      //   builder: (context, state) {
      //     final queryParams = state.uri.queryParameters;
      //     return RequireDataScreen(queryParams: queryParams);
      //   },
      // ),
    ],
  );
}

/// 🚀 Navigates to a new route and REPLACES the current route.
///    This means the current page is removed from the navigation stack.
// context.go('/home');

/// ➕ Navigates to a new route and ADDS it to the navigation stack.
///    This allows the user to press "Back" to return to the previous page.
// context.push('/details');

/// ✉️ Passes custom data (object or string) to the next screen using `extra`.
///    You can receive it in the destination page using `state.extra`.
// context.push('/details', extra: 'Hello from Home!');

/// 🔙 Pops the current route off the stack.
///    Used for going back programmatically (like Navigator.pop).
// context.pop();

/// 🧭 Navigates to a named route and REPLACES the current one.
///    You can pass dynamic parameters using `params`.
// context.goNamed('userProfile', params: {'id': '123'});

/// ➕ Navigates to a named route and ADDS it to the stack.
///    Allows back navigation and dynamic parameters.
// context.pushNamed('userProfile', params: {'id': '456'});

/// 🧭 Navigates to a named route with query parameters (e.g., ?tab=1)
///    Query parameters are optional and shown in the URL.
// context.pushNamed('search', queryParams: {'tab': '1'},);

/// ➕ Navigates with both dynamic route parameters and additional data (`extra`).
///    Example: /user/42 with some data object.
// context.pushNamed('userProfile', params: {'id': '42'}, extra: {'from': 'home'});
