import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Kemerin ardındaki gökyüzü vakte göre değişir
enum SkyPhase { dawn, day, afternoon, dusk, night }

/// Yatsıdan imsaka gece; imsak-güneş şafak; güneş-ikindi gündüz; ikindi-akşam ikindi; akşam-yatsı alacakaranlık
SkyPhase skyPhaseAt(
  DateTime now, {
  required DateTime imsak,
  required DateTime gunes,
  required DateTime ikindi,
  required DateTime aksam,
  required DateTime yatsi,
}) {
  if (now.isBefore(imsak) || !now.isBefore(yatsi)) return SkyPhase.night;
  if (now.isBefore(gunes)) return SkyPhase.dawn;
  if (now.isBefore(ikindi)) return SkyPhase.day;
  if (now.isBefore(aksam)) return SkyPhase.afternoon;
  return SkyPhase.dusk;
}

/// Sivri taş kemer; içinde vakte göre gökyüzü, uzakta minare ve kubbe silueti
class CourtyardArch extends StatelessWidget {
  const CourtyardArch({super.key, required this.phase, required this.child});

  final SkyPhase phase;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 0.9,
      child: CustomPaint(
        painter: _ArchPainter(phase),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 0, 32, 28),
          child: Align(alignment: Alignment.bottomCenter, child: child),
        ),
      ),
    );
  }
}

/// Kemer biçimi; [inset] ile içteki gökyüzü açıklığı çizilir
Path _archPath(Size s, double inset) {
  final l = inset, r = s.width - inset, top = inset * 0.7 + s.height * 0.02;
  final shoulder = s.height * 0.42;
  return Path()
    ..moveTo(l, s.height)
    ..lineTo(l, shoulder)
    ..quadraticBezierTo(l, s.height * 0.14 + inset * 0.3, s.width / 2, top)
    ..quadraticBezierTo(r, s.height * 0.14 + inset * 0.3, r, shoulder)
    ..lineTo(r, s.height)
    ..close();
}

class _ArchPainter extends CustomPainter {
  _ArchPainter(this.phase);

  final SkyPhase phase;

  static const _skies = {
    SkyPhase.dawn: [Color(0xFFE8B4A0), Color(0xFFF8E6D8)],
    SkyPhase.day: [Color(0xFFF1E2BE), Color(0xFFFBF3E2)],
    SkyPhase.afternoon: [Color(0xFFF3D9A8), Color(0xFFFBF3E2)],
    SkyPhase.dusk: [Color(0xFF8C6A86), Color(0xFFE9A47A)],
    SkyPhase.night: [Color(0xFF0F1528), Color(0xFF2A3352)],
  };

  @override
  void paint(Canvas canvas, Size size) {
    final night = phase == SkyPhase.night;
    final w = size.width, h = size.height;
    final outer = _archPath(size, w * 0.035);
    final inner = _archPath(size, w * 0.1);

    // Taş çerçeve
    canvas.drawPath(outer, Paint()..color = night ? Avlu.nightCard : Avlu.stoneDeep);
    canvas.drawPath(
      outer,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = night ? Avlu.gold.withValues(alpha: 0.8) : Avlu.lineDeep,
    );

    // Gökyüzü
    final sky = _skies[phase]!;
    canvas.save();
    canvas.clipPath(inner);
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: sky)
            .createShader(Offset.zero & size),
    );

    switch (phase) {
      case SkyPhase.night:
        final stars = Paint()..color = Avlu.moonlight;
        for (final (x, y, r) in const [
          (0.26, 0.30, 1.3), (0.40, 0.21, 1.0), (0.56, 0.46, 1.2), (0.30, 0.50, 1.0),
          (0.78, 0.53, 1.3), (0.46, 0.35, 0.9), (0.66, 0.28, 1.0), (0.22, 0.66, 0.9),
        ]) {
          canvas.drawCircle(Offset(w * x, h * y), r, stars);
        }
        // Hilal: büyük daireden kaydırılmış daire çıkarılır
        final c = Offset(w * 0.68, h * 0.31);
        final moon = Path.combine(
          PathOperation.difference,
          Path()..addOval(Rect.fromCircle(center: c, radius: w * 0.075)),
          Path()..addOval(Rect.fromCircle(center: c + Offset(w * 0.03, -w * 0.018), radius: w * 0.064)),
        );
        canvas.drawPath(moon, Paint()..color = const Color(0xFFE8C77D));
      case SkyPhase.dawn:
        canvas.drawCircle(Offset(w * 0.72, h * 0.74), w * 0.07, Paint()..color = const Color(0xFFF2A97E));
      case SkyPhase.day:
        canvas.drawCircle(Offset(w * 0.66, h * 0.28), w * 0.06, Paint()..color = const Color(0xFFF0C46E));
      case SkyPhase.afternoon:
        canvas.drawCircle(Offset(w * 0.72, h * 0.38), w * 0.06, Paint()..color = const Color(0xFFF0B65E));
      case SkyPhase.dusk:
        canvas.drawCircle(Offset(w * 0.32, h * 0.80), w * 0.08, Paint()..color = const Color(0xFFE5794F));
    }

    // Uzaktaki minare ve kubbe: alçak ve soluk, yazının önüne geçmesin
    final silhouette = Paint()
      ..color = night
          ? const Color(0xFF232B47)
          : Color.lerp(sky.last, Avlu.lineDeep, phase == SkyPhase.dusk ? 0.6 : 0.3)!;
    final mx = w * 0.16;
    canvas.drawPath(
      Path()
        ..moveTo(mx, h)
        ..lineTo(mx, h * 0.84)
        ..lineTo(mx + w * 0.016, h * 0.84)
        ..lineTo(mx + w * 0.016, h * 0.74)
        ..lineTo(mx + w * 0.026, h * 0.69)
        ..lineTo(mx + w * 0.036, h * 0.74)
        ..lineTo(mx + w * 0.036, h * 0.84)
        ..lineTo(mx + w * 0.052, h * 0.84)
        ..lineTo(mx + w * 0.052, h)
        ..close(),
      silhouette,
    );
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.62, h)
        ..lineTo(w * 0.62, h * 0.93)
        ..quadraticBezierTo(w * 0.72, h * 0.83, w * 0.82, h * 0.93)
        ..lineTo(w * 0.82, h)
        ..close(),
      silhouette,
    );

    // Gece: avluda yanan kandilin ışığı
    if (night) {
      final glow = Offset(w * 0.5, h * 0.88);
      canvas.drawCircle(
        glow,
        w * 0.22,
        Paint()
          ..shader = RadialGradient(colors: [
            const Color(0xFFE8C77D).withValues(alpha: 0.22),
            const Color(0xFFE8C77D).withValues(alpha: 0),
          ]).createShader(Rect.fromCircle(center: glow, radius: w * 0.22)),
      );
    }
    canvas.restore();

    // Kemerin iç kenarında elle çizilmiş gibi kesik çizgi
    final dash = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = (night ? Avlu.gold : Avlu.terracotta).withValues(alpha: 0.55);
    for (final metric in inner.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 6) {
        canvas.drawPath(metric.extractPath(d, math.min(d + 2, metric.length)), dash);
      }
    }
  }

  @override
  bool shouldRepaint(_ArchPainter old) => old.phase != phase;
}

/// İnce çizgili sekiz köşeli yıldız bordürü
class StarBand extends StatelessWidget {
  const StarBand({super.key, this.height = 16});

  final double height;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.outline.withValues(alpha: 0.7);
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(painter: _StarBandPainter(color)),
    );
  }
}

class _StarBandPainter extends CustomPainter {
  _StarBandPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9
      ..color = color;
    final s = size.height;
    final step = s * 1.6;
    // Kenardaki yıldızlar yarım kalmasın diye bordür ortalanır
    final count = ((size.width - s) / step).floor() + 1;
    final start = (size.width - (count - 1) * step) / 2;
    for (var i = 0; i < count; i++) {
      final c = Offset(start + step * i, s / 2);
      // Yıldızlar arasında ince bağ çizgisi: tek tek değil, örülmüş bir şerit gibi
      if (i > 0) canvas.drawLine(c - Offset(step - s * 0.45, 0), c - Offset(s * 0.45, 0), paint);
      final path = Path();
      for (var k = 0; k < 16; k++) {
        final r = k.isEven ? s * 0.45 : s * 0.3;
        final a = -math.pi / 2 + k * math.pi / 8;
        final p = c + Offset(math.cos(a) * r, math.sin(a) * r);
        k == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(path..close(), paint);
    }
  }

  @override
  bool shouldRepaint(_StarBandPainter old) => old.color != color;
}

/// Revak: günün vakitleri yan yana kemerli taşlarda; sıradaki vakit vurgulu
class ArcadeTimes extends StatelessWidget {
  const ArcadeTimes({super.key, required this.items, this.highlight});

  /// Sırayla (ad, "SS:DD")
  final List<(String, String)> items;
  final int? highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Row(
      children: [
        for (var i = 0; i < items.length; i++)
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              padding: const EdgeInsets.fromLTRB(2, 12, 2, 0),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest.withValues(alpha: 0.7),
                border: Border.all(color: i == highlight ? scheme.primary : scheme.outlineVariant),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(22), bottom: Radius.circular(4)),
              ),
              child: Column(
                children: [
                  FittedBox(
                    child: Text(
                      items[i].$2.replaceFirst(' ', '\n'), // ÖÖ/ÖS alt satırda
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: Avlu.display,
                        fontSize: 18,
                        fontVariations: Avlu.weight(i == highlight ? 600 : 450),
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    child: Text(
                      items[i].$1,
                      style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(height: 3, color: i == highlight ? scheme.primary : Colors.transparent),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
