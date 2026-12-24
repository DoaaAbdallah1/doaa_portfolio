import 'package:flutter/material.dart';

/// Stops the child's endless animations while it is scrolled out of view,
/// and gives it its own paint layer.
class OffscreenPause extends StatefulWidget {
  const OffscreenPause({super.key, required this.child});
  final Widget child;
  @override
  State<OffscreenPause> createState() => _State();
}

class _State extends State<OffscreenPause> {
  ScrollPosition? position;
  bool visible = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    position?.removeListener(check);
    position = Scrollable.maybeOf(context)?.position?..addListener(check);
    WidgetsBinding.instance.addPostFrameCallback((_) => check());
  }

  void check() {
    if (!mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final next = top < MediaQuery.sizeOf(context).height && top + box.size.height > 0;
    if (next != visible) setState(() => visible = next);
  }

  @override
  void dispose() {
    position?.removeListener(check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      TickerMode(enabled: visible, child: RepaintBoundary(child: widget.child));
}
