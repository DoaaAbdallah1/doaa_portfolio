import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../extensions/responsive_extension.dart';
import '../theme/app_typography.dart';
import 'reveal.dart';
/// One layout and heading style for every section.
class SectionShell extends StatelessWidget {
  const SectionShell({super.key, required this.tag, required this.title, required this.accent, required this.child, this.dark = false});
  final String tag, title, accent;
  final Widget child;
  final bool dark;
  @override
  Widget build(BuildContext context) => Container(
        color: dark ? AppColors.dark : null,
        padding: EdgeInsets.symmetric(horizontal: context.gutter, vertical: context.sp(112)),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Reveal(child: Text(tag, style: AppType.mono(12, AppColors.coral))),
              const SizedBox(height: 14),
              Reveal(order: 1, child: Text.rich(TextSpan(text: '$title ', style: AppType.display(context.sp(60), dark ? Colors.white : AppColors.ink),
                  children: [TextSpan(text: accent, style: AppType.serif(context.sp(68)))]))),
              const SizedBox(height: 48),
              child,
            ]),
          ),
        ),
      );
}
