import 'package:flutter/material.dart';
import 'package:project1/app/styles/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      // Primary color of the theme, set to white
      primaryColor: Colors.white, // Use white as the primary color

      // Background color for scaffold, set to white
      scaffoldBackgroundColor: AppColors.background, // Set scaffold background to white

      canvasColor: Colors.white,

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white, // Set app bar background to white
        elevation: 0, // Remove shadow from the app bar
        titleTextStyle: TextStyle(color: Colors.black), // Set app bar text color to black
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.black, // Set text color inside button to black
          backgroundColor: Colors.white, // Set button background to white
          side: const BorderSide(color: Colors.black), // Add a black border to the button
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.black, // Set text color inside text button to black
          backgroundColor: Colors.white, // Set button background to white
        ),
      ),

      iconTheme: const IconThemeData(
        color: Colors.black, // Set icon color to black
      ),

      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black), // Set border color to black
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black), // Set focused border color to black
        ),
        hintStyle: TextStyle(color: Colors.grey), // Set hint text color to grey
      ),

      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.black), // Set body text color to black
        bodyMedium: TextStyle(color: Colors.black), // Set additional body text color to black
        displayLarge: TextStyle(color: Colors.black), // Set headline text color to black
        displayMedium: TextStyle(color: Colors.black),
        displaySmall: TextStyle(color: Colors.black),
        headlineMedium: TextStyle(color: Colors.black),
        headlineSmall: TextStyle(color: Colors.black),
        titleLarge: TextStyle(color: Colors.black),
        titleMedium: TextStyle(color: Colors.black),
        titleSmall: TextStyle(color: Colors.black),
        bodySmall: TextStyle(color: Colors.black), // Set caption text color to black
        labelSmall: TextStyle(color: Colors.black), // Set overline text color to black
      ),
    );
  }
}
