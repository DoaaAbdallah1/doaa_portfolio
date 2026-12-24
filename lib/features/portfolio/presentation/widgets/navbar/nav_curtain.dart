import 'package:flutter/material.dart';
import '../../../../../core/core.dart';

/// Page transition: a dark sheet sweeps up, shows the tab name, then leaves.
class NavCurtain extends StatelessWidget {
  const NavCurtain({super.key, required this.animation, required this.label});
  final Animation<double> animation;
  final String label;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: animation,
        builder: (_, __) {
          final t = animation.value;
          if (t == 0 || t == 1) return const SizedBox.shrink();
          final dy = t < .5
              ? 1 - Curves.easeOutCubic.transform(t * 2)
              : -Curves.easeInCubic.transform((t - .5) * 2);
          return FractionalTranslation(
            translation: Offset(0, dy),
            child: ColoredBox(
              color: AppColors.dark,
              child: Center(
                child: Text.rich(TextSpan(
                    text: '✦  ',
                    style:
                        const TextStyle(color: AppColors.coral, fontSize: 28),
                    children: [
                      TextSpan(
                          text: label, style: AppType.serif(context.sp(88)))
                    ])),
              ),
            ),
          );
        },
      );
}
