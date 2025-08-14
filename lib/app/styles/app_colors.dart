import 'dart:ui';

class AppColors {
  // الوضع الحالي (false = فاتح، true = داكن)
  static bool isDark = false;

  static void setDarkMode(bool darkMode) {
    isDark = darkMode;
  }

  static Color get background =>
      isDark ? const Color(0xFF1D212D) : const Color(0xFFF7F7F7);
  static Color get brightWhite =>
      isDark ? const Color.fromARGB(255, 49, 53, 68) : const Color(0xFFFFFFFF);
  static Color get darkGreen => const Color(0xFF006A71);
  static Color get mediumGreen => const Color(0xFF48A6A7);
  static Color get lightGreen => const Color(0xFF9ACBD0);
  static Color get dark =>
      isDark ? const Color(0xFFF7F7F7) : const Color(0xFF1D212D);
  static Color get lightGray =>
      isDark ? const Color(0xFF1D212D) : const Color(0xFFC4C4DA);
  static Color get mediumGray => const Color(0xFF8E8EA9);
  static Color get darkGray => const Color(0xFF9B9B9B);
  static Color get red => const Color(0xFF96293a);
  static Color get blue => const Color(0xFF2196F3);
  static Color get orange => const Color(0xFFFF9800);
  static Color get purple => const Color(0xFF9C27B0);
}
