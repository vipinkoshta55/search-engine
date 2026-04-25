import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perplexity_clone/theme/colors.dart';

ThemeData darkThemeData(BuildContext context) {
  // final fontsize = MediaQuery.of(context).size.width * 0.05;

  return ThemeData(
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.submitButton,
      brightness: Brightness.dark,
    ),
    textTheme: GoogleFonts.latoTextTheme(
      ThemeData.dark().textTheme.copyWith(
        bodyMedium: const TextStyle(
          fontSize: 15,
          color: AppColors.whiteColor,
        ),
      ),
    ),
  );
}

ThemeData lightThemeData(BuildContext context) {
  final fontsize = MediaQuery.of(context).size.width * 0.05;
  final themeLight = ThemeData.light().copyWith(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
    textTheme: GoogleFonts.latoTextTheme().copyWith(
      bodyMedium: TextStyle(color: AppColors.whiteColor),
      titleLarge: TextStyle(
        color: AppColors.whiteColor,
        fontSize: fontsize,
      ),
    ),
  );

  return themeLight;
}
