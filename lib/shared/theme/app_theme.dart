import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const fontFamily = 'SpaceGrotesk';

  static ThemeData get dark => ThemeData(
    fontFamily: fontFamily,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.accent,
      brightness: Brightness.dark,
      primary: AppColors.accent,
      surface: AppColors.surface,
    ),
    textTheme: ThemeData.dark().textTheme.apply(
      fontFamily: fontFamily,
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
  );
}
