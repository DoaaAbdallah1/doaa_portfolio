import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../../core/core.dart';
import '../../../data/datasources/portfolio_data.dart';

class CopyableEmailButton extends StatefulWidget {
  const CopyableEmailButton({super.key});
  @override
  State<CopyableEmailButton> createState() => _State();
}

class _State extends State<CopyableEmailButton> {
  bool copied = false;
  Future<void> copy() async {
    await Clipboard.setData(ClipboardData(text: PortfolioData.profile.email));
    if (!mounted) return;
    setState(() => copied = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => copied = false);
  }

  @override
  Widget build(BuildContext context) => FilledButton(
        onPressed: copy,
        style: FilledButton.styleFrom(
            backgroundColor: AppColors.dark, padding: const EdgeInsets.all(20)),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(copied ? 'Copied!' : PortfolioData.profile.email,
              key: ValueKey(copied), style: AppType.body(15, Colors.white)),
        ),
      );
}
