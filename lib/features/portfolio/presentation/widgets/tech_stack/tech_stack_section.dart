import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/datasources/portfolio_data.dart';
import 'interactive_tech_row.dart';

class TechStackSection extends StatelessWidget {
  const TechStackSection({super.key});
  @override
  Widget build(BuildContext context) => SectionShell(
        tag: '03 // TOOLKIT',
        title: 'The tools behind',
        accent: 'the work.',
        child: LayoutBuilder(builder: (context, box) {
          final columns = box.maxWidth > 960
              ? 3
              : box.maxWidth > 620
                  ? 2
                  : 1;
          final width = (box.maxWidth - 20 * (columns - 1)) / columns;
          const skills = PortfolioData.skills;
          return Wrap(spacing: 20, runSpacing: 20, children: [
            for (var i = 0; i < skills.length; i++)
              SizedBox(
                // The last card fills the whole row.
                width: i == skills.length - 1 ? box.maxWidth : width,
                child: Reveal(
                    order: i + 2,
                    child: InteractiveTechRow(skills[i], index: i)),
              ),
          ]);
        }),
      );
}
