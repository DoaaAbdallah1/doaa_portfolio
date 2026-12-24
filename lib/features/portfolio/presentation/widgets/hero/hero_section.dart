import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/datasources/portfolio_data.dart';
import 'hero_headline_stack.dart';
import 'hero_parallax_visual.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onSelect});
  final ValueChanged<String> onSelect;

  Widget get pill => Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: const ShapeDecoration(
            color: AppColors.coral, shape: StadiumBorder()),
        child: Text('Code × Craft', style: AppType.body(14, AppColors.ink)),
      );

  Widget intro(double size) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text.rich(TextSpan(
            text: 'I build mobile experiences\nthat refuse to be ',
            style: AppType.body(size, AppColors.ink),
            children: [
              TextSpan(text: 'ordinary.', style: AppType.serif(size + 4))
            ])),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Text(PortfolioData.profile.tagline, style: AppType.body(15)),
        ),
      ]);

  Widget get buttons => Wrap(spacing: 12, runSpacing: 12, children: [
        FilledButton(
          onPressed: () => onSelect('Work'),
          style: FilledButton.styleFrom(
              backgroundColor: AppColors.ink,
              padding: const EdgeInsets.fromLTRB(24, 10, 10, 10)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text('View my work', style: AppType.body(15, Colors.white)),
            const SizedBox(width: 16),
            const CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.coral,
                child:
                    Icon(Icons.arrow_outward, size: 18, color: Colors.white)),
          ]),
        ),
        MagneticPillButton(
            label: 'Let’s talk', ghost: true, onTap: () => onSelect('Contact')),
      ]);

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.symmetric(horizontal: context.gutter, vertical: 40),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: LayoutBuilder(builder: (context, box) {
              if (box.maxWidth < 860) {
                final w = box.maxWidth;
                return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeroWord('DESIGN.', width: w * .85),
                      Align(
                          alignment: Alignment.centerRight,
                          child: HeroWord('DEVELOP.', width: w * .9, order: 1)),
                      HeroWord('CREATE.',
                          width: w * .85, color: AppColors.coral, order: 2),
                      const SizedBox(height: 20),
                      pill,
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 32),
                          child: HeroLogo(size: (w * .8).clamp(200.0, 360.0)),
                        ),
                      ),
                      intro(22),
                      const SizedBox(height: 24),
                      buttons,
                    ]);
              }
              // Wide screens: a fixed 1200 x 740 composition, scaled to fit.
              return FittedBox(
                fit: BoxFit.fitWidth,
                child: SizedBox(
                  width: 1200,
                  height: 740,
                  child: Stack(children: [
                    Positioned(
                        left: 680,
                        top: 0,
                        child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.slate)))),
                    const Positioned(
                        right: 40,
                        top: 40,
                        child: CircleAvatar(
                            radius: 30, backgroundColor: AppColors.coral)),
                    const Positioned(
                        left: 640, top: 0, child: RotatingStarIcon(size: 48)),
                    const Positioned(
                        left: 0,
                        top: 10,
                        child: HeroWord('DESIGN.', width: 640)),
                    const Positioned(
                        right: 0,
                        top: 160,
                        child: HeroWord('DEVELOP.', width: 740, order: 1)),
                    Positioned(left: 40, top: 215, child: pill),
                    const Positioned(
                        left: 40,
                        top: 310,
                        child: HeroWord('CREATE.',
                            width: 660, color: AppColors.coral, order: 2)),
                    const Positioned(
                        right: 60, top: 335, child: HeroLogo(size: 340)),
                    Positioned(
                        right: 0,
                        bottom: 0,
                        child: HeroBadge(onTap: () => onSelect('Work'))),
                    Positioned(left: 40, top: 490, child: intro(30)),
                    Positioned(left: 40, top: 665, child: buttons),
                  ]),
                ),
              );
            }),
          ),
        ),
      );
}
