import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project1/app/enums/user_role.dart';
import 'package:project1/data/models/doctors_response.dart';
import 'package:project1/data/models/recipe_response.dart';
import 'package:project1/data/models/doctor_response.dart';
import 'package:project1/presentation/pages/doctor_dashboard/doctor_dash_board_page.dart';
import 'package:project1/presentation/pages/doctor_examination/doctor_examination_page.dart';
import 'package:project1/presentation/pages/onboarding/onboarding_screen.dart';
import 'package:project1/presentation/pages/user_dashboard/user_dash_board_page.dart';
import 'package:project1/presentation/pages/user_medical_record/user_medical_record_page.dart';
import '../../presentation/pages/fill_data/fill_data_page.dart';
import '../../presentation/pages/login/login_page.dart';
import '../../presentation/pages/splash/splash_page.dart';
import '../../presentation/pages/user_book/user_book_page.dart';
import '../../presentation/pages/doctor_qr_scan/doctor_qr_scan_page.dart';
import '../../presentation/pages/user_recipe _details/user_recipe_details_screen.dart';
import '../../presentation/pages/doctor_medical_options/doctor_medical_options_screen.dart';
import '../../presentation/pages/eleven_labs_web_view/eleven_labs_web_view.dart';
import '../../presentation/pages/doctor_profile/doctor_personal_info_screen.dart';
import '../../business_logic/doctor_image_upload/doctor_image_upload_bloc.dart';
import 'app_routes.dart';
import 'package:project1/presentation/pages/verification/verification_page.dart';

class Pages {
  static final GoRouter appRouter = GoRouter(
    initialLocation: Routes.splashPath,
    routes: [
      GoRoute(
        path: Routes.splashPath,
        name: Routes.splash,
        builder: (context, state) {
          return const SplashPage();
        },
      ),
      GoRoute(
        path: Routes.onboardingPath,
        name: Routes.onboarding,
        builder: (context, state) {
          return const OnboardingScreen();
        },
      ),
      GoRoute(
        path: Routes.loginPath,
        name: Routes.login,
        builder: (context, state) {
          return const LoginPage();
        },
      ),
      GoRoute(
        path: Routes.verifyPath,
        name: Routes.verify,
        builder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return VerificationPage(
            phoneNumber: extraData['phoneNumber'] as String,
            role: extraData['role'] as UserRole,
          );
        },
      ),
      GoRoute(
        path: Routes.fillDataPath,
        name: Routes.fillData,
        builder: (context, state) {
          return const FillDataPage();
        },
      ),
      GoRoute(
        path: Routes.userHomePath,
        name: Routes.userHome,
        builder: (context, state) {
          return const UserDashBoardPage();
        },
      ),
      GoRoute(
        path: Routes.userBookingPath,
        name: Routes.userBooking,
        builder: (context, state) {
          final extraData = state.extra as DoctorsResponse;
          return UserBookPage(
            doctorInfo: extraData,
          );
        },
      ),
      GoRoute(
        path: Routes.userMedicalRecordPath,
        name: Routes.userMedicalRecord,
        builder: (context, state) {
          final patientId = state.extra as int? ?? 0;
          return UserMedicalRecordPage(patientId: patientId);
        },
      ),
      GoRoute(
        path: Routes.doctorHomePath,
        name: Routes.doctorHome,
        builder: (context, state) {
          return const DoctorDashBoardPage();
        },
      ),
      GoRoute(
        path: Routes.doctorQrScanPath,
        name: Routes.doctorQrScan,
        builder: (context, state) {
          return const DoctorQrScanPage();
        },
      ),
      GoRoute(
        path: Routes.userRecipeDetailsPath,
        name: Routes.userRecipeDetails,
        builder: (context, state) {
          final recipe = state.extra as RecipeResponse;
          return UserRecipeDetailsScreen(recipe: recipe);
        },
      ),
      GoRoute(
        path: Routes.doctorMedicalOptionsPath,
        name: Routes.doctorMedicalOptions,
        builder: (context, state) {
          final patientId = state.extra as int?;
          return DoctorMedicalOptionsScreen(patientId: patientId ?? 0);
        },
      ),
      GoRoute(
        path: Routes.doctorIssuePrescriptionPath,
        name: Routes.doctorIssuePrescription,
        builder: (context, state) {
          final dynamic extra = state.extra;
          int patientId = 0;
          int? sessionId;

          if (extra is int) {
            patientId = extra;
          } else if (extra is Map) {
            // Expecting keys: 'patientId' and/or 'sessionId'
            final map = extra as Map;
            final dynamic p = map['patientId'];
            final dynamic s = map['sessionId'];
            if (p is int) patientId = p;
            if (s is int) sessionId = s;
          }

          return DoctorExaminationPage(
            patientId: patientId,
            sessionId: sessionId,
          );
        },
      ),
      GoRoute(
        path: Routes.doctorPersonalInfoPath,
        name: Routes.doctorPersonalInfo,
        builder: (context, state) {
          final doctorData = state.extra as DoctorResponse;
          return BlocProvider(
            create: (_) => DoctorImageUploadBloc(),
            child: DoctorPersonalInfoScreen(doctorInfo: doctorData),
          );
        },
      ),
      GoRoute(
        path: Routes.elevenLabsPath,
        name: Routes.elevenLabs,
        builder: (context, state) {
          return ElevenLabsWebView();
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
