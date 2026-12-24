import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

final appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.canvas,
  colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.coral, surface: AppColors.canvas),
);
