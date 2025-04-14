import 'package:flutter/cupertino.dart';

/// Service responsible for handling the app's splash screen logic.
class SplashService {
  /// Redirects the user based on different app states:
  /// - Whether the app is being opened for the first time.
  /// - Whether the user is registered or not.
  /// - Whether the user requires additional student data.
  /// - Or if the app is ready for use.

  //TODO
  // static RouteSettings? redirect({
  //   required Function()? onFirstAppLaunch,
  //   required Function()? onUserNotRegistered,
  //   required Function()? onStudentDataNeeded,
  //   required Function()? onAppReady,
  // }) {
  //   bool isFirstTime = SettingsLocalRepository.isAppOpenedForFirstTime();
  //   String token = AuthLocalRepository.retrieveToken();
  //   bool isStudentDataRequired = AuthLocalRepository.isStudentDataRequired();
  //
  //   // Redirect based on the conditions
  //   if (isFirstTime) {
  //     SettingsLocalRepository.markAppAsOpened();
  //     return onFirstAppLaunch?.call(); // Redirect if it's the first app launch
  //   }
  //
  //   if (token.isEmpty) {
  //     return onUserNotRegistered
  //         ?.call(); // Redirect if the user is not registered
  //   }
  //
  //   if (isStudentDataRequired) {
  //     return onStudentDataNeeded
  //         ?.call(); // Redirect if additional student data is required
  //   }
  //
  //   return onAppReady?.call(); // Proceed if the app is ready
  // }
}