import 'package:flutter/material.dart';
import '../../../../../core/core.dart';
import '../../../data/datasources/portfolio_data.dart';

class IdCardFront extends StatelessWidget {
  const IdCardFront({super.key});
  @override
  Widget build(BuildContext context) {
    const p = PortfolioData.profile;
    return _Face(
      color: Colors.white,
      child: Column(children: [
        Container(
          height: 150,
          width: double.infinity,
          color: AppColors.coral,
          child: Stack(alignment: Alignment.center, children: [
            const Positioned(top: 14, child: _Slot()),
            Positioned(
                left: 16,
                top: 34,
                child:
                    Text('FLUTTER DEV', style: AppType.mono(10, Colors.white))),
            const Positioned(
                bottom: 16,
                child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: FlutterLogo(size: 44))),
          ]),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(p.name, style: AppType.display(28)),
                  Text(p.title,
                      textAlign: TextAlign.center, style: AppType.body(13)),
                  Text('● Open to remote work',
                      style: AppType.mono(11, AppColors.coral)),
                  Text(p.location, style: AppType.mono(11)),
                  const SizedBox(
                      width: double.infinity,
                      height: 30,
                      child: CustomPaint(painter: _Barcode())),
                ]),
          ),
        ),
      ]),
    );
  }
}

class IdCardBack extends StatelessWidget {
  const IdCardBack({super.key});
  @override
  Widget build(BuildContext context) => _Face(
        color: AppColors.dark,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Center(child: _Slot()),
            const Spacer(),
            Text('Clean code,\nthoughtful apps.', style: AppType.serif(32)),
            const Spacer(),
            for (final s in const [
              'Clean Architecture',
              'SOLID & MVVM',
              'REST APIs',
              'Responsive UI'
            ])
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: Colors.white12))),
                child: Text('✦  $s', style: AppType.body(13, Colors.white)),
              ),
            const Spacer(),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              for (final l in PortfolioData.socials.take(2))
                OutlinedButton(
                  onPressed: () => openLink(l.url),
                  style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.coral)),
                  child: Text(l.label, style: AppType.body(12, Colors.white)),
                ),
            ]),
          ]),
        ),
      );
}

class _Face extends StatelessWidget {
  const _Face({required this.color, required this.child});
  final Color color;
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
                color: Color(0x33000000), blurRadius: 40, offset: Offset(0, 22))
          ],
        ),
        foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.line)),
        child: child,
      );
}

/// The punched hole where the clasp holds the card.
class _Slot extends StatelessWidget {
  const _Slot();
  @override
  Widget build(BuildContext context) => Container(
      width: 54,
      height: 10,
      decoration: const ShapeDecoration(
          color: AppColors.canvas, shape: StadiumBorder()));
}

class _Barcode extends CustomPainter {
  const _Barcode();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.ink;
    var x = 12.0;
    for (var i = 0; x < size.width - 12; i++) {
      final w = 1.0 + (i * 7) % 4;
      canvas.drawRect(Rect.fromLTWH(x, 0, w, size.height), paint);
      x += w + 2 + i % 3;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
