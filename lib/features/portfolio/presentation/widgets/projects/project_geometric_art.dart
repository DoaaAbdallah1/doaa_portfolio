import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/models/project_model.dart';
class ProjectGeometricArt extends StatelessWidget {
  const ProjectGeometricArt({super.key, required this.project, required this.number, required this.active});
  final ProjectModel project;
  final int number;
  final bool active;
  Widget get fallback => Stack(alignment: Alignment.center, children: [
        Positioned(right: 24, bottom: -30, child: Text('0$number', style: AppType.display(180, Colors.grey.withValues(alpha: .2)))),
        AnimatedRotation(
          turns: active ? .125 : 0,
          duration: const Duration(milliseconds: 600),
          child: Container(width: 120, height: 120,
              decoration: BoxDecoration(color: AppColors.coral, borderRadius: BorderRadius.circular(number * 9.0))),
        ),
      ]);
  @override
  Widget build(BuildContext context) {
    final src = project.image;
    Widget error(BuildContext c, Object e, StackTrace? s) => fallback;
    return Container(
      height: context.isMobile ? 240 : 380,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: number.isOdd ? AppColors.dark : AppColors.line, borderRadius: BorderRadius.circular(28)),
      child: AnimatedScale(
        scale: active ? 1.04 : 1,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
        child: SizedBox.expand(
          child: src == null
              ? fallback
              : src.startsWith('http')
                  ? Image.network(src, fit: BoxFit.contain, errorBuilder: error)
                  : Image.asset(src, fit: BoxFit.contain, errorBuilder: error),
        ),
      ),
    );
  }
}
