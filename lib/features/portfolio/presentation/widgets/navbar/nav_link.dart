import 'package:flutter/material.dart';
import '../../../../../core/core.dart';

class NavLink extends StatefulWidget {
  const NavLink(this.label,
      {super.key, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  State<NavLink> createState() => _State();
}

class _State extends State<NavLink> {
  bool hover = false;
  @override
  Widget build(BuildContext context) => InkWell(
        onTap: widget.onTap,
        onHover: (v) => setState(() => hover = v),
        customBorder: const StadiumBorder(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: ShapeDecoration(
              color: widget.selected
                  ? AppColors.dark
                  : (hover ? AppColors.line : Colors.transparent),
              shape: const StadiumBorder()),
          child: Text(widget.label,
              style: AppType.body(
                  14, widget.selected ? Colors.white : AppColors.ink)),
        ),
      );
}
