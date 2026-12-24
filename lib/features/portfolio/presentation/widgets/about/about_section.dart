import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/datasources/portfolio_data.dart';
import 'capability_card.dart';
import 'swinging_id_badge.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.velocity});
  final ValueNotifier<double> velocity;

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      Text('01 // ABOUT', style: AppType.mono(12, AppColors.coral)),
      const SizedBox(height: 14),
      Text.rich(TextSpan(
          text: 'A little\n',
          style: AppType.display(context.sp(64)),
          children: [
            TextSpan(text: 'about me.', style: AppType.serif(context.sp(76))),
          ])),
      const SizedBox(height: 28),
      Text(PortfolioData.profile.summary,
          style: AppType.body(19, AppColors.ink)),
      const SizedBox(height: 24),
      for (final h in PortfolioData.profile.highlights)
        Container(
          padding: const EdgeInsets.fromLTRB(20, 8, 0, 8),
          decoration: const BoxDecoration(
              border:
                  Border(left: BorderSide(color: AppColors.coral, width: 2))),
          child: Text(h, style: AppType.body()),
        ),
      const SizedBox(height: 32),
      const CapabilityCard('01', 'Clean Architecture',
          'SOLID, MVVM, Feature-First, Repository Pattern, DI'),
      const CapabilityCard('02', 'State & Data',
          'Bloc/Cubit, Riverpod, Provider, Dio REST APIs, Firebase, Hive'),
      const CapabilityCard('03', 'UI/UX & Motion',
          'CustomPainter, Flutter Animations, Responsive Adaptive Layouts'),
    ];
    final text =
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < items.length; i++)
        Reveal(order: i ~/ 2, from: const Offset(-50, 0), child: items[i]),
    ]);
    // No top padding around the badge, so its strap hangs from the ribbon.
    final badge = Reveal(
        order: 2,
        from: const Offset(0, -80),
        child: OffscreenPause(child: SwingingIdBadge(velocity: velocity)));

    return Padding(
      padding: EdgeInsets.fromLTRB(context.gutter, 0, context.gutter, 96),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: context.isDesktop
              ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(
                      child: Padding(
                          padding: const EdgeInsets.only(top: 96),
                          child: text)),
                  const SizedBox(width: 56),
                  Expanded(child: badge),
                ])
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [badge, const SizedBox(height: 56), text]),
        ),
      ),
    );
  }
}
