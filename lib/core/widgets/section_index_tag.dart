import 'package:flutter/material.dart';
import '../theme/app_typography.dart';
class SectionIndexTag extends StatelessWidget {
  const SectionIndexTag(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) =>
      Padding(padding: const EdgeInsets.only(bottom: 16), child: Text(text, style: AppType.mono()));
}
