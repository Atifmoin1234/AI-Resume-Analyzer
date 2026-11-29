import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/theme.dart';

Color scoreColor(int s) => s >= 70
    ? AppColors.success
    : s >= 50
        ? AppColors.orange
        : AppColors.danger;

String scoreLabel(int s) => s >= 80
    ? 'Excellent'
    : s >= 65
        ? 'Good'
        : s >= 50
            ? 'Fair'
            : 'Needs work';

/// Centers content and limits width so the app looks good on web/tablets.
class ResponsiveBody extends StatelessWidget {
  const ResponsiveBody({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640), child: child),
      );
}

class AppCard extends StatelessWidget {
  const AppCard({super.key, required this.child, this.color, this.padding = const EdgeInsets.all(18)});
  final Widget child;
  final Color? color;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: color ?? Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(color: Color(0x1214213D), blurRadius: 16, offset: Offset(0, 6))
          ],
        ),
        child: child,
      );
}

class CardTitle extends StatelessWidget {
  const CardTitle(this.text, this.icon, {super.key, this.trailing});
  final String text;
  final IconData icon;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(children: [
          Icon(icon, size: 20, color: AppColors.blue),
          const SizedBox(width: 8),
          Expanded(
              child: Text(text,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600))),
          if (trailing != null) trailing!,
        ]),
      );
}

class SkillChips extends StatelessWidget {
  const SkillChips(this.items, {super.key, required this.bg, required this.fg});
  final List<String> items;
  final Color bg, fg;
  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: items
            .map((s) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
                  child: Text(s, style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600)),
                ))
            .toList(),
      );
}

class ScoreGauge extends StatelessWidget {
  const ScoreGauge(this.score, {super.key, this.size = 130});
  final int score;
  final double size;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _GaugePainter(score, scoreColor(score)),
          child: Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(
  '$score',
  style: TextStyle(
    fontSize: size * 0.3,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  ),
),
Text(
  '/ 100',
  style: TextStyle(
    fontSize: size * 0.1,
    color: Colors.white,
  ),
),
            ]),
          ),
        ),
      );
}

class _GaugePainter extends CustomPainter {
  _GaugePainter(this.score, this.color);
  final int score;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 12.0;
    final rect = Offset(stroke / 2, stroke / 2) & Size(size.width - stroke, size.height - stroke);
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = const Color(0xFFE5E9F2);
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawArc(rect, 0, math.pi * 2, false, track);
    canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * score / 100, false, arc);
  }

  @override
  bool shouldRepaint(covariant _GaugePainter old) => old.score != score || old.color != color;
}
