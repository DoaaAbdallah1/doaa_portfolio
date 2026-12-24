import 'package:flutter/material.dart';
import '../../../../core/widgets/offscreen_pause.dart';
import '../../../../core/widgets/reveal.dart';
import '../widgets/navbar/nav_curtain.dart';
import '../widgets/navbar/portfolio_navbar.dart';
import '../widgets/hero/hero_section.dart';
import '../widgets/marquee/infinite_marquee_ribbon.dart';
import '../widgets/about/about_section.dart';
import '../widgets/projects/projects_section.dart';
import '../widgets/tech_stack/tech_stack_section.dart';
import '../widgets/footer/contact_footer_section.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});
  @override
  State<PortfolioPage> createState() => _State();
}

class _State extends State<PortfolioPage> with SingleTickerProviderStateMixin {
  late final curtain = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1400));
  String tab = '';
  final active = ValueNotifier<String>('');

  // The active tab is the last section whose top passed 40% of the screen.
  void spy(ScrollMetrics metrics) {
    var current = '';
    final line = MediaQuery.sizeOf(context).height * .4;
    for (final entry in keys.entries) {
      final box = entry.value.currentContext?.findRenderObject();
      if (box is RenderBox && box.localToGlobal(Offset.zero).dy <= line)
        current = entry.key;
    }
    // The last section may be too short to reach that line.
    if (metrics.pixels >= metrics.maxScrollExtent - 4) current = keys.keys.last;
    active.value = current;
  }

  final ticks = <String, int>{};
  final keys = {
    for (final n in ['About', 'Work', 'Toolkit', 'Contact']) n: GlobalKey()
  };
  final velocity = ValueNotifier<double>(0);
  Future<void> go(String n) async {
    if (curtain.isAnimating) return;
    setState(() => tab = n);
    await curtain.animateTo(.5);
    if (!mounted) return;
    Scrollable.ensureVisible(keys[n]!.currentContext!);
    setState(() => ticks[n] = (ticks[n] ?? 0) + 1);
    await Future<void>.delayed(const Duration(milliseconds: 150));
    if (!mounted) return;
    await curtain.animateTo(1);
    if (mounted) curtain.value = 0;
  }

  @override
  void dispose() {
    velocity.dispose();
    active.dispose();
    curtain.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        endDrawer: ValueListenableBuilder<String>(
          valueListenable: active,
          builder: (_, value, __) => NavDrawer(onSelect: go, active: value),
        ),
        body: SafeArea(
          child: Stack(children: [
            Column(children: [
              ValueListenableBuilder<String>(
                valueListenable: active,
                builder: (_, value, __) =>
                    PortfolioNavbar(onSelect: go, active: value),
              ),
              Expanded(
                child: NotificationListener<ScrollUpdateNotification>(
                  onNotification: (n) {
                    velocity.value = n.scrollDelta ?? 0;
                    if (n.depth == 0) spy(n.metrics);
                    return false;
                  },
                  child: SingleChildScrollView(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          HeroSection(onSelect: go),
                          const OffscreenPause(child: InfiniteMarqueeRibbon()),
                          RevealScope(
                              tick: ticks['About'] ?? 0,
                              child: AboutSection(
                                  key: keys['About'], velocity: velocity)),
                          RevealScope(
                              tick: ticks['Work'] ?? 0,
                              child: ProjectsSection(key: keys['Work'])),
                          RevealScope(
                              tick: ticks['Toolkit'] ?? 0,
                              child: TechStackSection(key: keys['Toolkit'])),
                          RevealScope(
                              tick: ticks['Contact'] ?? 0,
                              child:
                                  ContactFooterSection(key: keys['Contact'])),
                        ]),
                  ),
                ),
              ),
            ]),
            Positioned.fill(child: NavCurtain(animation: curtain, label: tab)),
          ]),
        ),
      );
}
