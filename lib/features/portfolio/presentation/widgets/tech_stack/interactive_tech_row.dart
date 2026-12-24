import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/models/skill_category_model.dart';

/// Skill card in the same style as the other cards in the app.
class InteractiveTechRow extends StatefulWidget {
  const InteractiveTechRow(this.skill, {super.key, required this.index});
  final SkillCategoryModel skill;
  final int index;
  @override
  State<InteractiveTechRow> createState() => _State();
}

class _State extends State<InteractiveTechRow> {
  static const icons = [
    Icons.code_rounded,
    Icons.account_tree_rounded,
    Icons.sync_alt_rounded,
    Icons.cloud_rounded,
    Icons.storage_rounded,
    Icons.auto_awesome_rounded,
    Icons.construction_rounded
  ];
  bool hover = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
        onEnter: (_) => setState(() => hover = true),
        onExit: (_) => setState(() => hover = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          constraints: BoxConstraints(minHeight: context.isMobile ? 0 : 280),
          transform: Matrix4.translationValues(0, hover ? -10 : 0, 0),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: hover ? AppColors.coral : AppColors.line),
          ),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: hover ? AppColors.coral : AppColors.dark,
                    borderRadius: BorderRadius.circular(16)),
                child: Icon(icons[widget.index % icons.length],
                    color: Colors.white),
              ),
              const Spacer(),
              Text('0${widget.index + 1}',
                  style: AppType.display(44, AppColors.line)),
            ]),
            const SizedBox(height: 24),
            Text(widget.skill.title, style: AppType.display(22)),
            const SizedBox(height: 18),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final s in widget.skill.skills)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                      color: AppColors.canvas,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: AppColors.line)),
                  child: Text(s, style: AppType.body(13, AppColors.ink)),
                ),
            ]),
          ]),
        ),
      );
}
