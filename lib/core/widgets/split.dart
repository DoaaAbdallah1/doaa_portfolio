import 'package:flutter/material.dart';
import '../extensions/responsive_extension.dart';
class SplitLayout extends StatelessWidget {
  const SplitLayout({super.key, required this.left, required this.right});
  final Widget left, right;
  @override
  Widget build(BuildContext context) => context.isDesktop
      ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: left), const SizedBox(width: 56), Expanded(child: right)])
      : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [left, const SizedBox(height: 40), right]);
}
