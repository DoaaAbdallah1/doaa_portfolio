import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

abstract class AppType {
  static TextStyle display(double size, [Color color = AppColors.ink]) =>
      GoogleFonts.plusJakartaSans(
          fontSize: size,
          fontWeight: FontWeight.w800,
          height: 1.05,
          letterSpacing: -1.5,
          color: color);
  static TextStyle serif(double size) => GoogleFonts.instrumentSerif(
      fontSize: size,
      fontStyle: FontStyle.italic,
      height: 1.05,
      color: AppColors.coral);
  static TextStyle body([double size = 15, Color color = AppColors.slate]) =>
      GoogleFonts.inter(fontSize: size, height: 1.55, color: color);
  static TextStyle mono([double size = 12, Color color = AppColors.slate]) =>
      GoogleFonts.jetBrainsMono(fontSize: size, color: color);
}
