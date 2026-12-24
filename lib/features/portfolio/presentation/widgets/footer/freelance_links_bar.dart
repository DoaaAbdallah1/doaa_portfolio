import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/datasources/portfolio_data.dart';
import 'contact_link_tile.dart';

class FreelanceLinksBar extends StatelessWidget {
  const FreelanceLinksBar({super.key});
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final columns = box.maxWidth > 960
            ? 3
            : box.maxWidth > 620
                ? 2
                : 1;
        final width = (box.maxWidth - 16 * (columns - 1)) / columns;
        const links = PortfolioData.socials;
        return Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              for (var i = 0; i < links.length; i++)
                SizedBox(
                    width: width,
                    child:
                        Reveal(order: i + 3, child: ContactLinkTile(links[i]))),
            ]);
      });
}
