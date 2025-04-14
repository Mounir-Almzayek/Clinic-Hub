import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static TextStyle language(BuildContext context) {
    String languageCode = Localizations.localeOf(context).languageCode;

    return languageCode == 'ar'
        ? GoogleFonts.almarai()
        : GoogleFonts.montserrat();
  }
}

/*
  Text(
      text,
      style: AppTextStyles.language(context).copyWith(
        fontSize: 18,
        color: Color(0xff32324D),
        fontWeight: FontWeight.w500,
      ),
    )
*/