import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class GaugeChart extends StatelessWidget {
  final double value;
  final List<Color> colors;
  final IconData icon;
  final String label;
  final String amountText;

  const GaugeChart({
    super.key,
    required this.value,
    required this.colors,
    required this.icon,
    required this.label,
    required this.amountText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 140,
          height: 70, // tinggi = setengah lebar
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _GaugePainter(value, colors)),
              ),
              Positioned(
                left: 22,
                right: 22,
                bottom: 2,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    amountText,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 9,
              backgroundColor: AppColors.primary,
              child: Icon(icon, size: 12, color: Colors.white),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double value;
  final List<Color> colors;

  _GaugePainter(this.value, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 18.0;
    const gap = 0.04;
    final radius = (size.width - stroke) / 2;
    final center = Offset(size.width / 2, size.height);
    final rect = Rect.fromCircle(center: center, radius: radius);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    void arc(double start, double sweep, Color color) {
      if (sweep <= 0) return;
      paint.color = color;
      canvas.drawArc(rect, start, sweep, false, paint);
    }

    final v = value.clamp(0.0, 1.0);
    final segment = (math.pi * v) / colors.length;
    double start = math.pi;

    for (final c in colors) {
      arc(start, segment - gap, c);
      start += segment;
    }
    arc(start, math.pi * (1 - v) - gap, AppColors.gaugeTrack);
  }

  @override
  bool shouldRepaint(covariant _GaugePainter old) =>
      old.value != value || old.colors != colors;
}
