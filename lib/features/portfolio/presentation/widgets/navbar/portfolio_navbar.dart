import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import 'availability_badge.dart';
import 'nav_link.dart';
export 'nav_drawer.dart';

const navItems = ['About', 'Work', 'Toolkit', 'Contact'];

class PortfolioNavbar extends StatelessWidget {
  const PortfolioNavbar(
      {super.key, required this.onSelect, required this.active});
  final ValueChanged<String> onSelect;
  final String active;

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(horizontal: context.gutter, vertical: 14),
        decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.line))),
        child: Row(children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: AppColors.dark, borderRadius: BorderRadius.circular(12)),
            child: Text('DS', style: AppType.display(15, Colors.white)),
          ),
          const SizedBox(width: 12),
          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('DOAA ABDALLAH', style: AppType.display(15)),
                const AvailabilityBadge(),
              ]),
          const Spacer(),
          if (context.isDesktop) ...[
            Container(
              padding: const EdgeInsets.all(5),
              decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: const StadiumBorder(
                      side: BorderSide(color: AppColors.line))),
              child: Row(children: [
                for (final n in navItems)
                  NavLink(n, selected: n == active, onTap: () => onSelect(n)),
              ]),
            ),
            const Spacer(),
            MagneticPillButton(
                label: 'Let’s talk', onTap: () => onSelect('Contact')),
          ] else
            IconButton.filled(
              tooltip: 'Menu',
              style: IconButton.styleFrom(backgroundColor: AppColors.dark),
              onPressed: Scaffold.of(context).openEndDrawer,
              icon: const Icon(Icons.menu_rounded, color: Colors.white),
            ),
        ]),
      );
}
