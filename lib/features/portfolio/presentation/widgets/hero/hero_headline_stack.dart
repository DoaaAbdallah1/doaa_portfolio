import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/core.dart';

/// One giant headline word that fills the given width.
class HeroWord extends StatelessWidget {
  const HeroWord(this.text, {super.key, required this.width, this.color = AppColors.ink, this.order = 0});
  final String text;
  final double width;
  final Color color;
  final int order;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: width,
        child: ClipRect(
          child: FittedBox(
            fit: BoxFit.fitWidth,
            child: Text(text, style: GoogleFonts.archivoBlack(fontSize: 150, height: 1.05, letterSpacing: -3, color: color)),
          ).animate(delay: (120 * order).ms).slideY(begin: 1, end: 0, duration: 800.ms, curve: Curves.easeOutQuart),
        ),
      );
}
