import 'dart:math';

import 'package:flutter/material.dart';

/// 15 animated background themes (plus 'none').
/// Settings picker values, in display order.
const animatedThemeIds = <String>[
  'none',
  'letters',
  'birds',
  'flowers',
  'stars',
  'rain',
  'snow',
  'bubbles',
  'leaves',
  'hearts',
  'waves',
  'clouds',
  'butterflies',
  'sparkles',
  'geometric',
  'aurora',
];

const animatedThemeLabels = <String, String>{
  'none': 'None (নেই)',
  'letters': 'Letters (অক্ষর)',
  'birds': 'Birds (পাখি)',
  'flowers': 'Flowers (ফুল)',
  'stars': 'Stars (তারা)',
  'rain': 'Rain (বৃষ্টি)',
  'snow': 'Snow (তুষার)',
  'bubbles': 'Bubbles (বুদবুদ)',
  'leaves': 'Leaves (পাতা)',
  'hearts': 'Hearts (হৃদয়)',
  'waves': 'Waves (ঢেউ)',
  'clouds': 'Clouds (মেঘ)',
  'butterflies': 'Butterflies (প্রজাপতি)',
  'sparkles': 'Sparkles (ঝিলমিল)',
  'geometric': 'Geometric (জ্যামিতিক)',
  'aurora': 'Aurora (মেরুজ্যোতি)',
};

/// Animated background behind the whole app. Low-alpha painter so
/// text stays readable in light and dark mode.
class AnimatedThemeBackground extends StatefulWidget {
  final String themeId;
  final Widget child;
  const AnimatedThemeBackground({
    super.key,
    required this.themeId,
    required this.child,
  });

  @override
  State<AnimatedThemeBackground> createState() =>
      _AnimatedThemeBackgroundState();
}

class _AnimatedThemeBackgroundState extends State<AnimatedThemeBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: dark
                    ? [scheme.surface, scheme.surfaceContainerLowest]
                    : [
                        scheme.surface,
                        scheme.primaryContainer.withValues(alpha: 0.35),
                      ],
              ),
            ),
          ),
        ),
        if (widget.themeId != 'none')
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _anim,
              builder: (context, _) => CustomPaint(
                key: ValueKey('animated-theme-${widget.themeId}'),
                painter: _ThemePainter(widget.themeId, _anim.value, scheme),
              ),
            ),
          ),
        widget.child,
      ],
    );
  }
}

class _ThemePainter extends CustomPainter {
  final String id;
  final double t;
  final ColorScheme scheme;
  _ThemePainter(this.id, this.t, this.scheme);

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = Random(42);
    final colors = [
      scheme.primary,
      scheme.secondary,
      scheme.tertiary,
      Colors.pink,
      Colors.amber,
      Colors.lightBlue,
    ];
    if (id == 'waves' || id == 'aurora') {
      _bands(canvas, size, colors);
      return;
    }
    for (var i = 0; i < 28; i++) {
      final seedX = rnd.nextDouble();
      final seedY = rnd.nextDouble();
      final scale = 0.6 + rnd.nextDouble() * 0.9;
      final color = colors[i % colors.length].withValues(alpha: 0.20);
      final paint = Paint()..color = color;
      final falling = id == 'rain' || id == 'snow' || id == 'leaves';
      final rising = id == 'bubbles' || id == 'hearts';
      var y = seedY;
      if (falling) y = (seedY + t * (0.5 + scale * 0.5)) % 1.0;
      if (rising) y = (seedY - t * 0.4) % 1.0;
      final drift = sin((t * 2 * pi) + i) * 14;
      final pos = Offset(seedX * size.width + drift, y * size.height);
      final r = 9 * scale;
      switch (id) {
        case 'letters':
          const letters = ['A', 'B', 'অ', 'ক', 'E', 'ম', 'S', 'ই'];
          final tp = TextPainter(
            text: TextSpan(
              text: letters[i % letters.length],
              style: TextStyle(
                fontSize: 22 * scale,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            textDirection: TextDirection.ltr,
          )..layout();
          tp.paint(canvas, pos);
        case 'birds':
          final wing = sin(t * 2 * pi * 3 + i) * r * 0.5;
          final p = Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.4
            ..strokeCap = StrokeCap.round;
          canvas.drawArc(
            Rect.fromCenter(
              center: pos + Offset(-r * 0.7, wing),
              width: r * 1.6,
              height: r,
            ),
            pi * 1.1,
            pi * 0.8,
            false,
            p,
          );
          canvas.drawArc(
            Rect.fromCenter(
              center: pos + Offset(r * 0.7, wing),
              width: r * 1.6,
              height: r,
            ),
            pi * 1.1,
            pi * 0.8,
            false,
            p,
          );
        case 'flowers':
          for (var k = 0; k < 5; k++) {
            final a = k * 2 * pi / 5 + t * pi;
            canvas.drawCircle(
              pos + Offset(cos(a) * r * 0.7, sin(a) * r * 0.7),
              r * 0.55,
              paint,
            );
          }
          canvas.drawCircle(
            pos,
            r * 0.4,
            Paint()..color = Colors.amber.withValues(alpha: 0.35),
          );
        case 'stars':
        case 'sparkles':
          final tw = 0.6 + 0.4 * sin(t * 2 * pi * 2 + i * 1.7);
          _star(canvas, pos, r * tw, paint, points: id == 'stars' ? 5 : 4);
        case 'rain':
          canvas.drawLine(
            pos,
            pos + const Offset(-4, 22),
            Paint()
              ..color = Colors.lightBlue.withValues(alpha: 0.35)
              ..strokeWidth = 2,
          );
        case 'snow':
          canvas.drawCircle(
            pos,
            r * 0.35,
            Paint()..color = Colors.white.withValues(alpha: 0.55),
          );
        case 'bubbles':
          canvas.drawCircle(
            pos,
            r,
            Paint()
              ..color = color
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.8,
          );
          canvas.drawCircle(
            pos + Offset(-r * 0.3, -r * 0.3),
            r * 0.22,
            Paint()..color = Colors.white.withValues(alpha: 0.4),
          );
        case 'leaves':
          canvas.save();
          canvas.translate(pos.dx, pos.dy);
          canvas.rotate(t * 2 * pi + i);
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset.zero,
              width: r * 1.6,
              height: r * 0.8,
            ),
            Paint()..color = Colors.green.withValues(alpha: 0.25),
          );
          canvas.restore();
        case 'hearts':
          _heart(
            canvas,
            pos,
            r,
            Paint()..color = Colors.pink.withValues(alpha: 0.28),
          );
        case 'clouds':
          final cp = Paint()..color = Colors.white.withValues(alpha: 0.35);
          canvas.drawCircle(pos, r, cp);
          canvas.drawCircle(pos + Offset(r, r * 0.2), r * 0.8, cp);
          canvas.drawCircle(pos + Offset(-r, r * 0.25), r * 0.7, cp);
        case 'butterflies':
          final flap = 0.5 + 0.5 * sin(t * 2 * pi * 4 + i);
          final bp = Paint()..color = color;
          canvas.drawOval(
            Rect.fromCenter(
              center: pos + Offset(-r * 0.7, 0),
              width: r * 1.5 * flap + 4,
              height: r * 1.6,
            ),
            bp,
          );
          canvas.drawOval(
            Rect.fromCenter(
              center: pos + Offset(r * 0.7, 0),
              width: r * 1.5 * flap + 4,
              height: r * 1.6,
            ),
            bp,
          );
          canvas.drawCircle(
            pos,
            r * 0.25,
            Paint()..color = scheme.onSurface.withValues(alpha: 0.3),
          );
        case 'geometric':
          canvas.save();
          canvas.translate(pos.dx, pos.dy);
          canvas.rotate(t * 2 * pi + i);
          if (i.isEven) {
            canvas.drawRect(
              Rect.fromCenter(
                center: Offset.zero,
                width: r * 1.4,
                height: r * 1.4,
              ),
              Paint()
                ..color = color
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2,
            );
          } else {
            final path = Path()
              ..moveTo(0, -r)
              ..lineTo(r, r)
              ..lineTo(-r, r)
              ..close();
            canvas.drawPath(
              path,
              Paint()
                ..color = color
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2,
            );
          }
          canvas.restore();
        default:
          canvas.drawCircle(pos, r * 0.5, paint);
      }
    }
  }

  void _bands(Canvas canvas, Size size, List<Color> colors) {
    for (var b = 0; b < 4; b++) {
      final path = Path();
      final baseY =
          size.height * (id == 'waves' ? 0.72 + b * 0.07 : 0.12 + b * 0.10);
      path.moveTo(0, size.height);
      for (var x = 0.0; x <= size.width; x += 16) {
        final y = baseY + sin(x / 70 + t * 2 * pi + b * 1.3) * 22;
        path.lineTo(x, y);
      }
      path.lineTo(size.width, size.height);
      path.close();
      canvas.drawPath(
        path,
        Paint()
          ..color = colors[b % colors.length].withValues(
            alpha: id == 'waves' ? 0.16 : 0.13,
          ),
      );
    }
  }

  void _star(Canvas canvas, Offset c, double r, Paint paint, {int points = 5}) {
    final path = Path();
    for (var i = 0; i < points * 2; i++) {
      final rad = i.isEven ? r : r * 0.45;
      final a = i * pi / points - pi / 2;
      final p = c + Offset(cos(a) * rad, sin(a) * rad);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _heart(Canvas canvas, Offset c, double r, Paint paint) {
    final path = Path()
      ..moveTo(c.dx, c.dy + r * 0.9)
      ..cubicTo(
        c.dx - r * 1.4,
        c.dy,
        c.dx - r * 0.7,
        c.dy - r * 1.1,
        c.dx,
        c.dy - r * 0.35,
      )
      ..cubicTo(
        c.dx + r * 0.7,
        c.dy - r * 1.1,
        c.dx + r * 1.4,
        c.dy,
        c.dx,
        c.dy + r * 0.9,
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ThemePainter old) => old.t != t || old.id != id;
}
