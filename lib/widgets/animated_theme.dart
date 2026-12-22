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

/// Icon shown on each theme picker card.
const animatedThemeIcons = <String, IconData>{
  'none': Icons.block_outlined,
  'letters': Icons.abc,
  'birds': Icons.flutter_dash,
  'flowers': Icons.local_florist_outlined,
  'stars': Icons.star_outline,
  'rain': Icons.water_drop_outlined,
  'snow': Icons.ac_unit,
  'bubbles': Icons.bubble_chart_outlined,
  'leaves': Icons.eco_outlined,
  'hearts': Icons.favorite_border,
  'waves': Icons.waves,
  'clouds': Icons.cloud_outlined,
  'butterflies': Icons.pest_control_outlined,
  'sparkles': Icons.auto_awesome_outlined,
  'geometric': Icons.category_outlined,
  'aurora': Icons.nights_stay_outlined,
};

/// English and Bangla names shown separately on picker cards so both
/// stay clear and readable.
const animatedThemeNames = <String, (String, String)>{
  'none': ('None', 'নেই'),
  'letters': ('Letters', 'অক্ষর'),
  'birds': ('Birds', 'পাখি'),
  'flowers': ('Flowers', 'ফুল'),
  'stars': ('Stars', 'তারা'),
  'rain': ('Rain', 'বৃষ্টি'),
  'snow': ('Snow', 'তুষার'),
  'bubbles': ('Bubbles', 'বুদবুদ'),
  'leaves': ('Leaves', 'পাতা'),
  'hearts': ('Hearts', 'হৃদয়'),
  'waves': ('Waves', 'ঢেউ'),
  'clouds': ('Clouds', 'মেঘ'),
  'butterflies': ('Butterflies', 'প্রজাপতি'),
  'sparkles': ('Sparkles', 'ঝিলমিল'),
  'geometric': ('Geometric', 'জ্যামিতিক'),
  'aurora': ('Aurora', 'মেরুজ্যোতি'),
};

/// Accent colour for each theme's picker preview and icon.
const animatedThemeAccents = <String, Color>{
  'none': Color(0xFF78909C),
  'letters': Color(0xFF7C3AED),
  'birds': Color(0xFF039BE5),
  'flowers': Color(0xFFEC407A),
  'stars': Color(0xFFFFA000),
  'rain': Color(0xFF1E88E5),
  'snow': Color(0xFF5E92B8),
  'bubbles': Color(0xFF00ACC1),
  'leaves': Color(0xFF43A047),
  'hearts': Color(0xFFE91E63),
  'waves': Color(0xFF00838F),
  'clouds': Color(0xFF5C7C9C),
  'butterflies': Color(0xFF8E24AA),
  'sparkles': Color(0xFFF9A825),
  'geometric': Color(0xFF5E35B1),
  'aurora': Color(0xFF0EA5E9),
};

/// Small live preview of one animated theme for the picker grid.
/// Runs its own gentle animation; purely decorative.
class AnimatedThemePreview extends StatefulWidget {
  final String themeId;
  const AnimatedThemePreview({super.key, required this.themeId});

  @override
  State<AnimatedThemePreview> createState() => _AnimatedThemePreviewState();
}

class _AnimatedThemePreviewState extends State<AnimatedThemePreview>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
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
    final accent = animatedThemeAccents[widget.themeId] ?? scheme.primary;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: 0.38),
            scheme.surfaceContainerHighest.withValues(alpha: 0.35),
          ],
        ),
      ),
      child: widget.themeId == 'none'
          ? Center(
              child: Icon(
                Icons.block_outlined,
                color: scheme.onSurfaceVariant,
                size: 28,
              ),
            )
          : AnimatedBuilder(
              animation: _anim,
              builder: (context, _) => CustomPaint(
                painter: _ThemePainter(
                  widget.themeId,
                  _anim.value,
                  scheme,
                  strength: 1.0,
                ),
                size: Size.infinite,
              ),
            ),
    );
  }
}

/// Animated background behind the whole app. Shapes are large and
/// clearly recognizable; a light scrim plus solid card surfaces
/// keep text readable in light and dark mode.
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
      duration: const Duration(seconds: 9),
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
                    ? [
                        const Color(0xFF13263F),
                        const Color(0xFF0F1B2D),
                        const Color(0xFF1B2E4A),
                      ]
                    : [
                        const Color(0xFFFFFFFF),
                        const Color(0xFFEFF6FF),
                        const Color(0xFFFCE7F3),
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
                painter: _ThemePainter(
                  widget.themeId,
                  _anim.value,
                  scheme,
                  strength: 1.0,
                ),
              ),
            ),
          ),
        // Readability scrim: a translucent surface layer over the
        // animation so text on every screen stays clear and high
        // contrast, while the theme still shows through gently.
        if (widget.themeId != 'none')
          Positioned.fill(
            child: ColoredBox(
              key: const ValueKey('animated-theme-scrim'),
              color: scheme.surface.withValues(alpha: dark ? 0.16 : 0.20),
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

  /// 1.0 in picker previews (full strength so the theme is obvious),
  /// lower behind app content so text stays readable.
  final double strength;
  _ThemePainter(this.id, this.t, this.scheme, {this.strength = 0.62});

  double _a(double base) => (base * strength).clamp(0.0, 1.0);

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = Random(42);
    final accent = animatedThemeAccents[id] ?? scheme.primary;
    final colors = [
      accent,
      scheme.primary,
      Colors.pink.shade400,
      Colors.amber.shade600,
      Colors.lightBlue.shade600,
      Colors.deepPurple.shade400,
    ];
    if (id == 'waves' || id == 'aurora') {
      _bands(canvas, size, colors);
      return;
    }
    for (var i = 0; i < 26; i++) {
      final seedX = rnd.nextDouble();
      final seedY = rnd.nextDouble();
      final scale = 0.6 + rnd.nextDouble() * 0.9;
      final color = colors[i % colors.length].withValues(alpha: _a(0.85));
      final paint = Paint()..color = color;
      final falling = id == 'rain' || id == 'snow' || id == 'leaves';
      final rising = id == 'bubbles' || id == 'hearts';
      var y = seedY;
      if (falling) y = (seedY + t * (0.5 + scale * 0.5)) % 1.0;
      if (rising) y = (seedY - t * 0.4) % 1.0;
      final drift = sin((t * 2 * pi) + i) * 26;
      final pos = Offset(seedX * size.width + drift, y * size.height);
      final r = 17 * scale;
      switch (id) {
        case 'letters':
          const letters = ['A', 'B', 'অ', 'ক', 'E', 'ম', 'S', 'ই'];
          final tp = TextPainter(
            text: TextSpan(
              text: letters[i % letters.length],
              style: TextStyle(
                fontSize: 38 * scale,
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
            ..strokeWidth = 4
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
          // Body, head and beak so it reads clearly as a bird.
          canvas.drawOval(
            Rect.fromCenter(center: pos, width: r * 1.5, height: r * 0.85),
            paint,
          );
          canvas.drawCircle(pos + Offset(r * 0.8, -r * 0.35), r * 0.42, paint);
          final beak = Path()
            ..moveTo(pos.dx + r * 1.15, pos.dy - r * 0.35)
            ..lineTo(pos.dx + r * 1.65, pos.dy - r * 0.18)
            ..lineTo(pos.dx + r * 1.12, pos.dy - r * 0.05)
            ..close();
          canvas.drawPath(
            beak,
            Paint()..color = Colors.orange.shade700.withValues(alpha: _a(0.95)),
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
            r * 0.45,
            Paint()..color = Colors.amber.shade700.withValues(alpha: _a(0.95)),
          );
          canvas.drawLine(
            pos + Offset(0, r * 0.8),
            pos + Offset(0, r * 2.0),
            Paint()
              ..color = Colors.green.shade700.withValues(alpha: _a(0.9))
              ..strokeWidth = 3.4
              ..strokeCap = StrokeCap.round,
          );
          canvas.drawOval(
            Rect.fromCenter(
              center: pos + Offset(r * 0.45, r * 1.55),
              width: r * 1.1,
              height: r * 0.5,
            ),
            Paint()..color = Colors.green.shade500.withValues(alpha: _a(0.9)),
          );
        case 'stars':
        case 'sparkles':
          final tw = 0.6 + 0.4 * sin(t * 2 * pi * 2 + i * 1.7);
          _star(canvas, pos, r * tw, paint, points: id == 'stars' ? 5 : 4);
        case 'rain':
          canvas.drawLine(
            pos,
            pos + const Offset(-7, 40),
            Paint()
              ..color = Colors.blue.shade600.withValues(alpha: _a(0.85))
              ..strokeWidth = 3.4,
          );
        case 'snow':
          canvas.drawCircle(
            pos,
            r * 0.55,
            Paint()..color = Colors.white.withValues(alpha: _a(0.95)),
          );
        case 'bubbles':
          canvas.drawCircle(
            pos,
            r,
            Paint()
              ..color = color
              ..style = PaintingStyle.stroke
              ..strokeWidth = 3,
          );
          canvas.drawCircle(
            pos + Offset(-r * 0.3, -r * 0.3),
            r * 0.22,
            Paint()..color = Colors.white.withValues(alpha: _a(0.85)),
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
            Paint()..color = Colors.green.shade600.withValues(alpha: _a(0.85)),
          );
          canvas.restore();
        case 'hearts':
          _heart(
            canvas,
            pos,
            r,
            Paint()..color = Colors.pink.shade400.withValues(alpha: _a(0.85)),
          );
        case 'clouds':
          final cp = Paint()..color = Colors.white.withValues(alpha: _a(0.9));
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
            Paint()..color = scheme.onSurface.withValues(alpha: _a(0.8)),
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
                ..strokeWidth = 3.4,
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
                ..strokeWidth = 3.4,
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
            alpha: _a(id == 'waves' ? 0.55 : 0.5),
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
