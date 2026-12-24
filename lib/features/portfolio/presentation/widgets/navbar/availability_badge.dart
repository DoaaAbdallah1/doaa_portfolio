import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../core/core.dart';

class AvailabilityBadge extends StatelessWidget {
  const AvailabilityBadge({super.key});
  @override
  Widget build(BuildContext context) =>
      Row(mainAxisSize: MainAxisSize.min, children: [
        const RepaintBoundary(
                child: Icon(Icons.circle, size: 8, color: Colors.green))
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .fade(begin: .3, duration: 900.ms),
        const SizedBox(width: 6),
        Text('AVAILABLE FOR WORK', style: AppType.mono(10)),
      ]);
}
