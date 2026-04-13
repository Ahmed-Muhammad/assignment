import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gazzer_assesment/core/styles/app_colors.dart';
import 'package:gazzer_assesment/core/styles/app_text_style.dart';

ThemeData darkTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: AppFontFamily.bricolageGrotesque,
    scaffoldBackgroundColor: AppColors.darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      surface: AppColors.darkBackground,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      titleTextStyle: semiBoldStyle(fontSize: 16, color: Colors.white),
      iconTheme: const IconThemeData(color: Colors.white),
    ),
    dividerColor: AppColors.darkDivider,
  );
}
