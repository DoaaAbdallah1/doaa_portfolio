import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/datasources/portfolio_data.dart';
import 'copyable_email_button.dart';
import 'freelance_links_bar.dart';

class ContactFooterSection extends StatelessWidget {
  const ContactFooterSection({super.key});
  @override
  Widget build(BuildContext context) => SectionShell(
        dark: true,
        tag: '04 // CONTACT',
        title: 'Let’s build something',
        accent: 'great.',
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Reveal(
            order: 2,
            child: Container(
              padding: EdgeInsets.all(context.isMobile ? 24 : 40),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.coral, Color(0xFF9E2A14)]),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 24,
                runSpacing: 24,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Text(
                        'Have an app idea or an open role? Tell me about it.',
                        style: AppType.display(context.sp(34), Colors.white)),
                  ),
                  const CopyableEmailButton(),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const FreelanceLinksBar(),
          const SizedBox(height: 72),
          const Divider(color: Colors.white24),
          const SizedBox(height: 20),
          Text(
              '${PortfolioData.profile.name}  •  ${PortfolioData.profile.location}',
              style: AppType.mono(12, Colors.white54)),
        ]),
      );
}
