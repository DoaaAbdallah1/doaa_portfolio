import 'package:flutter/material.dart';

/// Changing [tick] replays every Reveal below this scope.
class RevealScope extends InheritedWidget {
  const RevealScope({super.key, required this.tick, required super.child});
  final int tick;
  @override
  bool updateShouldNotify(RevealScope oldWidget) => tick != oldWidget.tick;
}

/// Animates its child in when it scrolls into view, staggered by [order].
class Reveal extends StatefulWidget {
  const Reveal({super.key, this.order = 0, this.from = const Offset(0, 70), required this.child});
  final int order;
  final Offset from;
  final Widget child;
  @override
  State<Reveal> createState() => _State();
}

class _State extends State<Reveal> with SingleTickerProviderStateMixin {
  static const length = 800;
  late final c = AnimationController(vsync: this);
  ScrollPosition? position;
  int delay = 0;
  int? tick;
  bool shown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = Scrollable.maybeOf(context)?.position;
    if (next != position) {
      position?.removeListener(check);
      position = next?..addListener(check);
    }
    MediaQuery.sizeOf(context); // check again after a resize
    final newTick = context.dependOnInheritedWidgetOfExactType<RevealScope>()?.tick ?? 0;
    if (tick != null && newTick != tick) {
      // A tab was chosen: replay after the curtain starts to leave.
      shown = true;
      play(300 + widget.order * 110);
    }
    tick = newTick;
    WidgetsBinding.instance.addPostFrameCallback((_) => check());
  }

  void play(int wait) {
    delay = wait;
    c.duration = Duration(milliseconds: wait + length);
    c.forward(from: 0);
  }

  void check() {
    if (!mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final bottom = top + box.size.height;
    final screen = MediaQuery.sizeOf(context).height;
    if (!shown && top < screen - 60 && bottom > 60) {
      shown = true;
      play((widget.order % 4) * 90);
    } else if (shown && (top > screen || bottom < 0)) {
      // Fully off screen: reset, so it animates again next time.
      shown = false;
      c.value = 0;
    }
  }

  @override
  void dispose() {
    position?.removeListener(check);
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: c,
        child: RepaintBoundary(child: widget.child),
        builder: (_, child) {
          final elapsed = c.value * (delay + length) - delay;
          final t = Curves.easeOutCubic.transform((elapsed / length).clamp(0.0, 1.0));
          return Opacity(
            opacity: t,
            child: Transform.translate(offset: widget.from * (1 - t), child: child),
          );
        },
      );
}
