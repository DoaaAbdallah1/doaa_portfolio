import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/datasources/portfolio_data.dart';
import 'project_showcase_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});
  @override
  Widget build(BuildContext context) {
    const all = PortfolioData.projects;
    return SectionShell(
      tag: '02 // PROJECTS',
      title: 'Things I’ve',
      accent: 'built.',
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < all.length; i++)
          Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : 88),
              child: Reveal(
                  order: i == 0 ? 2 : 3,
                  child: ProjectShowcaseCard(all[i], i + 1))),
      ]),
    );
  }
}
