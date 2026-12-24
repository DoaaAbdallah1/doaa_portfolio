import 'package:flutter/material.dart';
import '../../../../../core/core.dart';

class CapabilityCard extends StatefulWidget {
  const CapabilityCard(this.index, this.title, this.body, {super.key});
  final String index, title, body;
  @override
  State<CapabilityCard> createState() => _State();
}

class _State extends State<CapabilityCard> {
  bool hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
        onEnter: (_) => setState(() => hover = true),
        onExit: (_) => setState(() => hover = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: Colors.white,
              border:
                  Border.all(color: hover ? AppColors.coral : AppColors.line),
              borderRadius: BorderRadius.circular(28)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(widget.index, style: AppType.mono(14, AppColors.coral)),
            const SizedBox(width: 16),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(widget.title, style: AppType.display(20)),
                  Text(widget.body, style: AppType.body(14)),
                ])),
          ]),
        ),
      );
}
