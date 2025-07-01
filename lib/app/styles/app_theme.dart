import 'package:flutter/material.dart';
import 'package:project1/app/styles/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {

    return ThemeData(
      // Primary color of the theme, set to white
      primaryColor: AppColors.background, // Use white as the primary color

      // Background color for scaffold, set to white
      scaffoldBackgroundColor: AppColors.background, // Set scaffold background to white

      canvasColor: AppColors.background,

      appBarTheme:  AppBarTheme(
        backgroundColor: AppColors.background, // Set app bar background to white
        elevation: 0, // Remove shadow from the app bar
        titleTextStyle: TextStyle(color:AppColors.dark), // Set app bar text color to black
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: AppColors.dark, // Set text color inside button to black
          backgroundColor: AppColors.background, // Set button background to white
          side:  BorderSide(color: AppColors.dark), // Add a black border to the button
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor:AppColors.dark, // Set text color inside text button to black
          backgroundColor: AppColors.background, // Set button background to white
        ),
      ),

      iconTheme:  IconThemeData(
        color: AppColors.dark, // Set icon color to black
      ),

      inputDecorationTheme:  InputDecorationTheme(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.dark), // Set border color to black
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.dark), // Set focused border color to black
        ),
        hintStyle: TextStyle(color: Colors.grey), // Set hint text color to grey
      ),

      textTheme:  TextTheme(
        bodyLarge: TextStyle(color: AppColors.dark), // Set body text color to black
        bodyMedium: TextStyle(color: AppColors.dark), // Set additional body text color to black
        displayLarge: TextStyle(color: AppColors.dark), // Set headline text color to black
        displayMedium: TextStyle(color: AppColors.dark),
        displaySmall: TextStyle(color: AppColors.dark),
        headlineMedium: TextStyle(color: AppColors.dark),
        headlineSmall: TextStyle(color: AppColors.dark),
        titleLarge: TextStyle(color: AppColors.dark),
        titleMedium: TextStyle(color: AppColors.dark),
        titleSmall: TextStyle(color: AppColors.dark),
        bodySmall: TextStyle(color: AppColors.dark), // Set caption text color to black
        labelSmall: TextStyle(color: AppColors.dark), // Set overline text color to black
      ),
    );
  }

  // static ThemeData get darkTheme {
  //   return ThemeData(
  //     brightness: Brightness.dark,
  //     primaryColor: Colors.black,
  //     scaffoldBackgroundColor: Colors.black,
  //     canvasColor: Colors.grey[900],
  //     appBarTheme: const AppBarTheme(
  //       backgroundColor: Colors.black,
  //       elevation: 0,
  //       titleTextStyle: TextStyle(color: Colors.white),
  //     ),
  //     elevatedButtonTheme: ElevatedButtonThemeData(
  //       style: ElevatedButton.styleFrom(
  //         foregroundColor: Colors.white,
  //         backgroundColor: Colors.grey[800],
  //         side: const BorderSide(color: Colors.white),
  //       ),
  //     ),
  //     textButtonTheme: TextButtonThemeData(
  //       style: TextButton.styleFrom(
  //         foregroundColor: Colors.white,
  //         backgroundColor: Colors.grey[850],
  //       ),
  //     ),
  //     iconTheme: const IconThemeData(color: Colors.white),
  //     inputDecorationTheme: const InputDecorationTheme(
  //       border: OutlineInputBorder(
  //         borderSide: BorderSide(color: Colors.white),
  //       ),
  //       focusedBorder: OutlineInputBorder(
  //         borderSide: BorderSide(color: Colors.white),
  //       ),
  //       hintStyle: TextStyle(color: Colors.grey),
  //     ),
  //     textTheme: const TextTheme(
  //       bodyLarge: TextStyle(color: Colors.white),
  //       bodyMedium: TextStyle(color: Colors.white),
  //       displayLarge: TextStyle(color: Colors.white),
  //       displayMedium: TextStyle(color: Colors.white),
  //       displaySmall: TextStyle(color: Colors.white),
  //       headlineMedium: TextStyle(color: Colors.white),
  //       headlineSmall: TextStyle(color: Colors.white),
  //       titleLarge: TextStyle(color: Colors.white),
  //       titleMedium: TextStyle(color: Colors.white),
  //       titleSmall: TextStyle(color: Colors.white),
  //       bodySmall: TextStyle(color: Colors.white),
  //       labelSmall: TextStyle(color: Colors.white),
  //     ),
  //   );
  // }
}

