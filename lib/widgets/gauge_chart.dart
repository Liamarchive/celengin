import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Gauge setengah lingkaran. Tiap segmen = satu kategori, lebarnya sesuai
/// porsi kategori itu dari total. [values] dan [colors] harus sama panjang
/// dan sama urutannya. Kalau semua nilai 0, yang digambar track kosong.
class GaugeChart extends StatelessWidget {
  final List<int> values;
  final List<Color> colors;
  final IconData icon;
  final String label;
  final String amountText;

  GaugeChart({
    super.key,
    required this.values,
    required this.colors,
    required this.icon,
    required this.label,
    required this.amountText,
  }) : assert(values.length == colors.length);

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
                child: CustomPaint(painter: _GaugePainter(values, colors)),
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
  final List<int> values;
  final List<Color> colors;

  _GaugePainter(this.values, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 18.0;
    const gap = 0.04; // celah antar segmen (radian)
    final radius = (size.width - stroke) / 2;
    final center = Offset(size.width / 2, size.height);
    final rect = Rect.fromCircle(center: center, radius: radius);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    final total = values.fold<int>(0, (sum, v) => sum + v);

    // Belum ada data: gambar track kosong.
    if (total <= 0) {
      paint.color = AppColors.gaugeTrack;
      canvas.drawArc(rect, math.pi, math.pi, false, paint);
      return;
    }

    // Hanya kategori yang punya nilai yang digambar. Celah cuma ada di
    // antara dua segmen yang tampil, jadi total sapuan selalu pas setengah
    // lingkaran dan segmen kecil tidak hilang tertelan celah.
    final visible = [
      for (var i = 0; i < values.length; i++)
        if (values[i] > 0) i,
    ];
    final available = math.pi - gap * (visible.length - 1);

    var start = math.pi;
    for (final i in visible) {
      final sweep = available * values[i] / total;
      paint.color = colors[i];
      canvas.drawArc(rect, start, sweep, false, paint);
      start += sweep + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _GaugePainter old) =>
      !listEquals(old.values, values) || !listEquals(old.colors, colors);
}
