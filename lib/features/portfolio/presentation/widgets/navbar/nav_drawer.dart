import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/datasources/portfolio_data.dart';
import 'portfolio_navbar.dart' show navItems;

class NavDrawer extends StatelessWidget {
  const NavDrawer({super.key, required this.onSelect, required this.active});
  final ValueChanged<String> onSelect;
  final String active;

  @override
  Widget build(BuildContext context) => Drawer(
        backgroundColor: AppColors.dark,
        child: SafeArea(
          child: ListView(padding: const EdgeInsets.all(28), children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                  tooltip: 'Close',
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded, color: Colors.white)),
            ),
            const SizedBox(height: 24),
            for (var i = 0; i < navItems.length; i++)
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  onSelect(navItems[i]);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: const BoxDecoration(
                      border:
                          Border(bottom: BorderSide(color: Colors.white12))),
                  child: Row(children: [
                    Text('0${i + 1}', style: AppType.mono(12, AppColors.coral)),
                    const SizedBox(width: 18),
                    Text(navItems[i],
                        style: navItems[i] == active
                            ? AppType.serif(36)
                            : AppType.display(30, Colors.white)),
                  ]),
                ),
              ),
            const SizedBox(height: 40),
            Text(PortfolioData.profile.email,
                style: AppType.mono(12, Colors.white54)),
          ]),
        ),
      );
}
