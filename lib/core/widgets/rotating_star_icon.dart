import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
class RotatingStarIcon extends StatefulWidget {
  const RotatingStarIcon({super.key, this.size = 22});
  final double size;
  @override
  State<RotatingStarIcon> createState() => _State();
}
class _State extends State<RotatingStarIcon> with SingleTickerProviderStateMixin {
  late final c = AnimationController(vsync: this, duration: const Duration(seconds: 6))..repeat();
  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => RotationTransition(
      turns: c, child: Text('✦', style: TextStyle(fontSize: widget.size, color: AppColors.coral)));
}
