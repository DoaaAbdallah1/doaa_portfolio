import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'id_card_faces.dart';
import 'lanyard_strap_painter.dart';

class SwingingIdBadge extends StatefulWidget {
  const SwingingIdBadge({super.key, required this.velocity});
  final ValueNotifier<double> velocity;
  @override
  State<SwingingIdBadge> createState() => _State();
}

class _State extends State<SwingingIdBadge> with TickerProviderStateMixin {
  late final swing = AnimationController.unbounded(vsync: this);
  late final idle =
      AnimationController(vsync: this, duration: const Duration(seconds: 4))
        ..repeat();
  bool back = false;
  void release([double v = 0]) => swing.animateWith(SpringSimulation(
      const SpringDescription(mass: 1, stiffness: 40, damping: 2),
      swing.value,
      0,
      v));
  void onScroll() {
    if (!swing.isAnimating)
      release((widget.velocity.value * .02).clamp(-1.0, 1.0));
  }

  @override
  void initState() {
    super.initState();
    widget.velocity.addListener(onScroll);
  }

  @override
  void dispose() {
    widget.velocity.removeListener(onScroll);
    swing.dispose();
    idle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Center(
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => release(.8),
          child: GestureDetector(
            onTap: () => setState(() => back = !back),
            onHorizontalDragUpdate: (d) =>
                swing.value = (swing.value - d.delta.dx * .004).clamp(-.5, .5),
            onHorizontalDragEnd: (_) => release(),
            child: AnimatedBuilder(
              animation: Listenable.merge([swing, idle]),
              builder: (_, child) => Transform.rotate(
                  alignment: Alignment.topCenter,
                  angle: swing.value + sin(idle.value * 2 * pi) * .025,
                  child: RepaintBoundary(child: child)),
              child: SizedBox(
                width: 270,
                child: Column(children: [
                  const SizedBox(
                      width: 270,
                      height: 230,
                      child: CustomPaint(painter: LanyardStrapPainter())),
                  TweenAnimationBuilder<double>(
                    tween: Tween(end: back ? pi : 0),
                    duration: const Duration(milliseconds: 700),
                    curve: Curves.easeInOutBack,
                    builder: (_, a, __) => Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, .001)
                        ..rotateY(a),
                      child: AspectRatio(
                        aspectRatio: .65,
                        child: a < pi / 2
                            ? const IdCardFront()
                            : Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.rotationY(pi),
                                child: const IdCardBack()),
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ),
      );
}
