import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/core.dart';

/// Floating Flutter logo inside two soft circles. Everything scales with [size].
class HeroLogo extends StatelessWidget {
  const HeroLogo({super.key, this.size = 320});
  final double size;

  Widget circle(double diameter, Color color, {Color? border}) => Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            border: border == null ? null : Border.all(color: border)),
      );

  @override
  Widget build(BuildContext context) => OffscreenPause(
        child: SizedBox.square(
          dimension: size,
          child: Stack(alignment: Alignment.center, children: [
            circle(size, Colors.transparent, border: AppColors.line),
            circle(size * .78, Colors.white, border: AppColors.line),
            RepaintBoundary(child: FlutterLogo(size: size * .46))
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .moveY(
                    begin: -size * .03,
                    end: size * .03,
                    duration: 2600.ms,
                    curve: Curves.easeInOut),
            Align(
                alignment: const Alignment(-.75, -.75),
                child: CircleAvatar(
                    radius: size * .045, backgroundColor: AppColors.coral)),
          ]),
        ),
      );
}

/// Round badge with rotating text around a coral arrow button.
class HeroBadge extends StatelessWidget {
  const HeroBadge({super.key, required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => OffscreenPause(
          child: SizedBox(
        width: 130,
        height: 130,
        child: Stack(alignment: Alignment.center, children: [
          const RepaintBoundary(
                  child:
                      CustomPaint(size: Size(130, 130), painter: _RingText()))
              .animate(onPlay: (c) => c.repeat())
              .rotate(duration: 14.seconds),
          IconButton.filled(
            tooltip: 'View my work',
            onPressed: onTap,
            style: IconButton.styleFrom(
                backgroundColor: AppColors.coral,
                fixedSize: const Size(58, 58)),
            icon: const Icon(Icons.arrow_downward, color: Colors.white),
          ),
        ]),
      ));
}

class _RingText extends CustomPainter {
  const _RingText();
  @override
  void paint(Canvas canvas, Size size) {
    const text = 'AVAILABLE FOR WORK • FLUTTER DEVELOPER • ';
    canvas.translate(size.width / 2, size.height / 2);
    for (var i = 0; i < text.length; i++) {
      final letter = TextPainter(
          text: TextSpan(text: text[i], style: AppType.mono(9, AppColors.ink)),
          textDirection: TextDirection.ltr)
        ..layout();
      letter.paint(canvas, Offset(-letter.width / 2, -size.height / 2 + 6));
      canvas.rotate(2 * pi / text.length);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
