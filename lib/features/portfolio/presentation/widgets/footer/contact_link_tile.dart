import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../../core/core.dart';
import '../../../data/models/social_link_model.dart';

class ContactLinkTile extends StatefulWidget {
  const ContactLinkTile(this.link, {super.key});
  final SocialLinkModel link;
  @override
  State<ContactLinkTile> createState() => _State();
}

class _State extends State<ContactLinkTile> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    final label = widget.link.label;
    final caption = switch (label) {
      'GitHub' => 'Code and projects',
      'LinkedIn' => 'Professional profile',
      'WhatsApp' => 'Send a quick message',
      _ => 'Hire me as a freelancer',
    };
    final ink = hover ? AppColors.ink : Colors.white;
    return InkWell(
      onTap: () => openLink(widget.link.url),
      onHover: (v) => setState(() => hover = v),
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, hover ? -8 : 0, 0),
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: hover ? AppColors.canvas : Colors.white.withValues(alpha: .05),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: hover ? AppColors.canvas : Colors.white12),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: AppColors.coral,
              child: FaIcon(
                  switch (label) {
                    'GitHub' => FontAwesomeIcons.github,
                    'LinkedIn' => FontAwesomeIcons.linkedinIn,
                    'WhatsApp' => FontAwesomeIcons.whatsapp,
                    _ => FontAwesomeIcons.briefcase,
                  },
                  color: Colors.white,
                  size: 20),
            ),
            const Spacer(),
            AnimatedRotation(
                turns: hover ? .125 : 0,
                duration: const Duration(milliseconds: 350),
                child: Icon(Icons.north_east_rounded, color: ink)),
          ]),
          const SizedBox(height: 28),
          Text(label, style: AppType.display(28, ink)),
          const SizedBox(height: 4),
          Text(caption,
              style:
                  AppType.body(14, hover ? AppColors.slate : Colors.white60)),
        ]),
      ),
    );
  }
}
