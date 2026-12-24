import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/models/project_model.dart';
import 'demo_video_dialog.dart';

class ProjectDetailsModal extends StatelessWidget {
  const ProjectDetailsModal(this.project, {super.key});
  final ProjectModel project;

  Widget label(String text) => Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 14), child: Text(text, style: AppType.display(18)));

  @override
  Widget build(BuildContext context) => Dialog(
        backgroundColor: AppColors.canvas,
        insetPadding: const EdgeInsets.all(20),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: SingleChildScrollView(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
              Container(
                color: AppColors.dark,
                padding: const EdgeInsets.all(28),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(project.category, style: AppType.mono(12, AppColors.coral))),
                    IconButton(
                        tooltip: 'Close',
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded, color: Colors.white)),
                  ]),
                  Text(project.title, style: AppType.display(context.sp(44), Colors.white)),
                  const SizedBox(height: 12),
                  Text(project.description, style: AppType.body(16, Colors.white70)),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  label('What it does'),
                  for (final f in project.features)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: AppColors.line),
                          borderRadius: BorderRadius.circular(16)),
                      child: Row(children: [
                        const Icon(Icons.check_rounded, size: 18, color: AppColors.coral),
                        const SizedBox(width: 12),
                        Expanded(child: Text(f, style: AppType.body(14, AppColors.ink))),
                      ]),
                    ),
                  label('Built with'),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    for (final t in project.tech)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: const ShapeDecoration(color: AppColors.dark, shape: StadiumBorder()),
                        child: Text(t, style: AppType.body(13, Colors.white)),
                      ),
                  ]),
                  const SizedBox(height: 32),
                  Wrap(spacing: 12, runSpacing: 12, children: [
                    MagneticPillButton(label: 'GitHub', onTap: () => openLink(project.github)),
                    if (project.store != null)
                      MagneticPillButton(
                          label: 'Get it on ${project.storeName}', onTap: () => openLink(project.store!)),
                    if (project.video != null)
                      MagneticPillButton(
                          label: 'Watch demo',
                          ghost: true,
                          onTap: () => showDialog<void>(
                              context: context,
                              builder: (_) => DemoVideoDialog(project.title, project.video!))),
                  ]),
                ]),
              ),
            ]),
          ),
        ),
      );
}