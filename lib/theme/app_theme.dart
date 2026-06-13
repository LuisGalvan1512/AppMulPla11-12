import 'package:flutter/cupertino.dart';

class AppTheme {
  // Premium iOS Light Mode colors
  static const Color primaryColor = Color(0xFF5856D6); // Indigo accent
  static const Color successColor = Color(0xFF34C759); // iOS system green
  static const Color dangerColor = Color(0xFFFF3B30); // iOS system red
  
  // Custom light palette mirroring iOS Light Theme
  static const Color backgroundColor = Color(0xFFF2F2F7); // Grouped light background
  static const Color cardBackgroundColor = CupertinoColors.white; // Card backgrounds
  static const Color borderSeparatorColor = Color(0xFFE5E5EA); // Clean gray separator
  static const Color textPrimaryColor = CupertinoColors.black;
  static const Color textSecondaryColor = Color(0xFF8E8E93); // iOS secondary label gray

  static CupertinoThemeData get lightTheme {
    return const CupertinoThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      barBackgroundColor: Color(0xEEFFFFFF), // Semi-transparent white
      textTheme: CupertinoTextThemeData(
        primaryColor: textPrimaryColor,
        navTitleTextStyle: TextStyle(
          color: textPrimaryColor,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.4,
        ),
        navLargeTitleTextStyle: TextStyle(
          color: textPrimaryColor,
          fontSize: 34,
          fontWeight: FontWeight.bold,
          letterSpacing: -1.0,
        ),
        textStyle: TextStyle(
          color: textPrimaryColor,
          fontSize: 16,
          letterSpacing: -0.3,
          fontFamily: '.SF Pro Text',
        ),
        actionTextStyle: TextStyle(
          color: primaryColor,
          fontSize: 17,
        ),
        pickerTextStyle: TextStyle(
          color: textPrimaryColor,
          fontSize: 21,
        ),
      ),
    );
  }
}
