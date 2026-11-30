import 'package:flutter/material.dart';

/// Minimal monochrome vector icons for external links and store platforms.
class EditorialBrandIcon extends StatelessWidget {
  const EditorialBrandIcon.linkedin({
    super.key,
    this.size = 18,
    required this.color,
  }) : _kind = _BrandKind.linkedin;

  const EditorialBrandIcon.github({
    super.key,
    this.size = 18,
    required this.color,
  }) : _kind = _BrandKind.github;

  const EditorialBrandIcon.playStore({
    super.key,
    this.size = 18,
    required this.color,
  }) : _kind = _BrandKind.playStore;

  const EditorialBrandIcon.appStore({
    super.key,
    this.size = 18,
    required this.color,
  }) : _kind = _BrandKind.appStore;

  final double size;
  final Color color;
  final _BrandKind _kind;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _BrandIconPainter(kind: _kind, color: color),
      ),
    );
  }
}

enum _BrandKind { linkedin, github, playStore, appStore }

class _BrandIconPainter extends CustomPainter {
  const _BrandIconPainter({required this.kind, required this.color});

  final _BrandKind kind;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fill = Paint()..color = color;

    switch (kind) {
      case _BrandKind.linkedin:
        final rect = RRect.fromRectAndRadius(
          Rect.fromLTWH(1.5, 1.5, size.width - 3, size.height - 3),
          const Radius.circular(3),
        );
        canvas.drawRRect(rect, stroke);
        // "i" dot + stem
        canvas.drawCircle(
          Offset(size.width * 0.32, size.height * 0.33),
          1.1,
          fill,
        );
        canvas.drawLine(
          Offset(size.width * 0.32, size.height * 0.45),
          Offset(size.width * 0.32, size.height * 0.72),
          stroke,
        );
        // "n" arch
        final nPath = Path()
          ..moveTo(size.width * 0.50, size.height * 0.72)
          ..lineTo(size.width * 0.50, size.height * 0.45)
          ..quadraticBezierTo(
            size.width * 0.68,
            size.height * 0.42,
            size.width * 0.70,
            size.height * 0.55,
          )
          ..lineTo(size.width * 0.70, size.height * 0.72);
        canvas.drawPath(nPath, stroke);

      case _BrandKind.github:
        final r = size.width * 0.42;
        final c = Offset(size.width / 2, size.height / 2);
        canvas.drawCircle(c, r, stroke);
        final inner = Path()
          ..moveTo(c.dx - r * 0.35, c.dy + r * 0.92)
          ..lineTo(c.dx - r * 0.35, c.dy + r * 0.32)
          ..quadraticBezierTo(
            c.dx,
            c.dy + r * 0.05,
            c.dx + r * 0.35,
            c.dy + r * 0.32,
          )
          ..lineTo(c.dx + r * 0.35, c.dy + r * 0.92);
        canvas.drawPath(inner, stroke);

      case _BrandKind.playStore:
        final path = Path()
          ..moveTo(size.width * 0.22, size.height * 0.16)
          ..lineTo(size.width * 0.84, size.height * 0.5)
          ..lineTo(size.width * 0.22, size.height * 0.84)
          ..close();
        canvas.drawPath(path, stroke);

      case _BrandKind.appStore:
        final aPath = Path()
          ..moveTo(size.width * 0.22, size.height * 0.78)
          ..lineTo(size.width * 0.50, size.height * 0.20)
          ..lineTo(size.width * 0.78, size.height * 0.78);
        canvas.drawPath(aPath, stroke);
        canvas.drawLine(
          Offset(size.width * 0.32, size.height * 0.60),
          Offset(size.width * 0.68, size.height * 0.60),
          stroke,
        );
    }
  }

  @override
  bool shouldRepaint(covariant _BrandIconPainter oldDelegate) =>
      oldDelegate.kind != kind || oldDelegate.color != color;
}
