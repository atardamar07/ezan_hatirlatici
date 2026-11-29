import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Hazır Material ikonları yerine ince çizgili, el çizimi havasında ikonlar (24x24 tasarım ızgarası)
enum LineGlyph { prayers, qibla, calendar, more, tasbih, bell, settings, star }

class LineIcon extends StatelessWidget {
  const LineIcon(this.glyph, {super.key, this.size = 24, this.color});

  final LineGlyph glyph;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? IconTheme.of(context).color ?? Theme.of(context).colorScheme.onSurface;
    return SizedBox.square(dimension: size, child: CustomPaint(painter: _GlyphPainter(glyph, c)));
  }
}

class _GlyphPainter extends CustomPainter {
  _GlyphPainter(this.glyph, this.color);

  final LineGlyph glyph;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color;

    switch (glyph) {
      case LineGlyph.prayers: // kemerli kapı
        canvas.drawPath(
          Path()
            ..moveTo(5, 21)
            ..lineTo(5, 11)
            ..quadraticBezierTo(5, 5, 12, 3)
            ..quadraticBezierTo(19, 5, 19, 11)
            ..lineTo(19, 21)
            ..close(),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(9, 21)
            ..lineTo(9, 16)
            ..arcToPoint(const Offset(15, 16), radius: const Radius.circular(3))
            ..lineTo(15, 21),
          p,
        );
      case LineGlyph.qibla: // pusula
        canvas.drawCircle(const Offset(12, 12), 8.5, p);
        canvas.drawPath(
          Path()
            ..moveTo(14.5, 9.5)
            ..lineTo(13, 13)
            ..lineTo(9.5, 14.5)
            ..lineTo(11, 11)
            ..close(),
          p,
        );
      case LineGlyph.calendar: // takvim üzerinde hilal
        canvas.drawRRect(RRect.fromLTRBR(4, 5, 20, 20, const Radius.circular(2)), p);
        canvas.drawLine(const Offset(4, 9.5), const Offset(20, 9.5), p);
        canvas.drawLine(const Offset(9, 3), const Offset(9, 7), p);
        canvas.drawLine(const Offset(15, 3), const Offset(15, 7), p);
        canvas.drawPath(
          Path.combine(
            PathOperation.difference,
            Path()..addOval(Rect.fromCircle(center: const Offset(12, 15), radius: 3)),
            Path()..addOval(Rect.fromCircle(center: const Offset(13.4, 14.2), radius: 2.5)),
          ),
          p,
        );
      case LineGlyph.more: // dört köşeli yıldız
        canvas.drawPath(_star(const Offset(12, 12), 4, 8, 3), p);
      case LineGlyph.tasbih: // tespih taneleri
        for (var i = 0; i < 9; i++) {
          final a = -math.pi / 2 + i * 2 * math.pi / 10;
          canvas.drawCircle(Offset(12 + math.cos(a) * 7, 11 + math.sin(a) * 7), 1.5, p);
        }
        canvas.drawLine(const Offset(12, 18), const Offset(12, 22), p);
      case LineGlyph.bell:
        canvas.drawPath(
          Path()
            ..moveTo(6, 17)
            ..lineTo(6, 11)
            ..arcToPoint(const Offset(18, 11), radius: const Radius.circular(6))
            ..lineTo(18, 17)
            ..lineTo(19.5, 19)
            ..lineTo(4.5, 19)
            ..close(),
          p,
        );
        canvas.drawLine(const Offset(10, 21.5), const Offset(14, 21.5), p);
      case LineGlyph.settings: // sekiz kollu güneş/çark
        canvas.drawCircle(const Offset(12, 12), 3, p);
        for (var i = 0; i < 8; i++) {
          final a = i * math.pi / 4;
          final d = Offset(math.cos(a), math.sin(a));
          canvas.drawLine(const Offset(12, 12) + d * 6, const Offset(12, 12) + d * 9, p);
        }
      case LineGlyph.star: // beş köşeli yıldız
        canvas.drawPath(_star(const Offset(12, 12.5), 5, 9, 3.8), p);
    }
  }

  static Path _star(Offset c, int points, double outer, double inner) {
    final path = Path();
    for (var k = 0; k < points * 2; k++) {
      final r = k.isEven ? outer : inner;
      final a = -math.pi / 2 + k * math.pi / points;
      final pt = c + Offset(math.cos(a) * r, math.sin(a) * r);
      k == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
    }
    return path..close();
  }

  @override
  bool shouldRepaint(_GlyphPainter old) => old.glyph != glyph || old.color != color;
}
