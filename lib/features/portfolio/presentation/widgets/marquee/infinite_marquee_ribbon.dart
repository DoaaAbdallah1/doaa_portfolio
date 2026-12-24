import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/core.dart';

class InfiniteMarqueeRibbon extends StatefulWidget {
  const InfiniteMarqueeRibbon({super.key});
  @override
  State<InfiniteMarqueeRibbon> createState() => _State();
}

class _State extends State<InfiniteMarqueeRibbon>
    with SingleTickerProviderStateMixin {
  late final c =
      AnimationController(vsync: this, duration: const Duration(seconds: 40))
        ..repeat();
  static const words = [
    'FLUTTER',
    'DART',
    'CLEAN ARCHITECTURE',
    'SOLID',
    'MVVM',
    'UI/UX',
    'CROSS-PLATFORM'
  ];

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  // Words alternate between solid and outlined lettering.
  Widget word(int i, double size) {
    final outline = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = Colors.white;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Text(words[i],
          style: i.isEven
              ? GoogleFonts.archivoBlack(fontSize: size, color: Colors.white)
              : GoogleFonts.archivoBlack(fontSize: size, foreground: outline)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = context.sp(42);
    return Container(
      height: size * 2.2,
      color: AppColors.dark,
      child: ClipRect(
        child: OverflowBox(
          maxWidth: double.infinity,
          alignment: Alignment.centerLeft,
          child: AnimatedBuilder(
            animation: c,
            builder: (_, child) => FractionalTranslation(
                translation: Offset(-.5 * c.value, 0), child: child),
            child: RepaintBoundary(
                child: Row(mainAxisSize: MainAxisSize.min, children: [
              for (var copy = 0; copy < 2; copy++)
                for (var i = 0; i < words.length; i++) ...[
                  word(i, size),
                  Text('✦',
                      style: TextStyle(
                          fontSize: size * .7, color: AppColors.coral))
                ],
            ])),
          ),
        ),
      ),
    );
  }
}
