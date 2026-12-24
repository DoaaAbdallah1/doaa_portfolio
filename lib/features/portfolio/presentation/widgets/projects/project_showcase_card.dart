import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/models/project_model.dart';
import 'demo_video_dialog.dart';
import 'project_details_modal.dart';
import 'project_geometric_art.dart';
class ProjectShowcaseCard extends StatefulWidget {
  const ProjectShowcaseCard(this.project, this.number, {super.key});
  final ProjectModel project;
  final int number;
  @override
  State<ProjectShowcaseCard> createState() => _State();
}
class _State extends State<ProjectShowcaseCard> {
  bool hover = false;
  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final art = MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: ProjectGeometricArt(project: p, number: widget.number, active: hover),
    );
    final info = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('0${widget.number}  ${p.category}', style: AppType.mono(12, AppColors.coral)),
      const SizedBox(height: 10),
      if (p.store != null)
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: const ShapeDecoration(color: AppColors.dark, shape: StadiumBorder()),
          child: Text('● Live on ${p.storeName}', style: AppType.mono(11, Colors.white)),
        ),
      Text(p.title, style: AppType.display(context.sp(40))),
      const SizedBox(height: 14),
      Text(p.description, style: AppType.body(17)),
      const SizedBox(height: 16),
      for (final f in p.features.take(3))
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(children: [
            const Icon(Icons.check_rounded, size: 18, color: AppColors.coral),
            const SizedBox(width: 10),
            Expanded(child: Text(f, style: AppType.body(14, AppColors.ink))),
          ]),
        ),
      const SizedBox(height: 16),
      Text(p.tech.join('  /  '), style: AppType.mono()),
      const SizedBox(height: 24),
      Wrap(spacing: 12, runSpacing: 12, children: [
        MagneticPillButton(label: 'View details',
            onTap: () => showDialog<void>(context: context, builder: (_) => ProjectDetailsModal(p))),
        if (p.store != null) MagneticPillButton(label: 'Get it on ${p.storeName}', onTap: () => openLink(p.store!)),
        if (p.video != null) MagneticPillButton(label: 'Watch demo', ghost: true, onTap: () => showDialog<void>(context: context, builder: (_) => DemoVideoDialog(p.title, p.video!))),
        MagneticPillButton(label: 'GitHub', ghost: true, onTap: () => openLink(p.github)),
      ]),
    ]);
    if (!context.isDesktop) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [art, const SizedBox(height: 24), info]);
    }
    final reverse = widget.number.isEven;
    return Row(children: [
      Expanded(flex: 6, child: reverse ? info : art),
      const SizedBox(width: 56),
      Expanded(flex: reverse ? 6 : 5, child: reverse ? art : info),
    ]);
  }
}