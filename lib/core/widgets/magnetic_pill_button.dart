import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../theme/app_typography.dart';
class MagneticPillButton extends StatefulWidget {
  const MagneticPillButton({super.key, required this.label, required this.onTap, this.ghost = false});
  final String label;
  final VoidCallback onTap;
  final bool ghost;
  @override
  State<MagneticPillButton> createState() => _State();
}
class _State extends State<MagneticPillButton> {
  Offset pull = Offset.zero;
  @override
  Widget build(BuildContext context) => MouseRegion(
        onHover: (e) {
          final s = context.size!;
          setState(() => pull = (e.localPosition - s.center(Offset.zero)) * .15);
        },
        onExit: (_) => setState(() => pull = Offset.zero),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          transform: Matrix4.translationValues(pull.dx, pull.dy, 0),
          child: FilledButton(
            onPressed: widget.onTap,
            style: FilledButton.styleFrom(
              backgroundColor: widget.ghost ? Colors.transparent : AppColors.ink,
              side: const BorderSide(color: AppColors.ink),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            ),
            child: Text(widget.label, style: AppType.body(14, widget.ghost ? AppColors.ink : Colors.white)),
          ),
        ),
      );
}
