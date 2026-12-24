import 'package:flutter/material.dart';
import '../../../../../core/core.dart';

class LanyardStrapPainter extends CustomPainter {
  const LanyardStrapPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    final dark = Paint()..color = AppColors.dark;
    canvas.drawRect(Rect.fromLTWH(x - 17, 8, 34, size.height - 34),
        Paint()..color = AppColors.coral);
    final weave = Paint()..color = AppColors.dark.withValues(alpha: .25);
    for (var y = 12.0; y < size.height - 30; y += 6) {
      canvas.drawLine(Offset(x - 17, y), Offset(x + 17, y + 3), weave);
    }
    canvas.drawRRect(
        RRect.fromLTRBR(x - 28, 0, x + 28, 14, const Radius.circular(5)), dark);
    final metal = Paint()
      ..color = Colors.blueGrey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    canvas.drawCircle(Offset(x, size.height - 18), 10, metal);
    canvas.drawRRect(
        RRect.fromLTRBR(x - 12, size.height - 8, x + 12, size.height + 6,
            const Radius.circular(4)),
        dark);
    final text = TextPainter(
        text: TextSpan(
            text: 'FLUTTER DEV • CLEAN CODE',
            style: AppType.mono(8, Colors.white)),
        textDirection: TextDirection.ltr)
      ..layout();
    canvas.translate(x, (size.height - 26) / 2);
    canvas.rotate(1.5708);
    text.paint(canvas, Offset(-text.width / 2, -text.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
