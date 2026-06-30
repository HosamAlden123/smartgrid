import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class InstantConsumptionCard extends StatelessWidget {
  final double currentWatts;
  final double maxWattsLimit;
  final String connectionStatus;

  const InstantConsumptionCard({
    Key? key,
    this.currentWatts = 1056,
    this.maxWattsLimit = 3000,
    this.connectionStatus = 'checking',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final double sweepPercentage = (currentWatts / maxWattsLimit).clamp(0.0, 1.0);
    return Container(
      margin: EdgeInsets.all(10),
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: colors.onSurface),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'الاستهلاك اللحظي',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Gap(2),
                  Text('يتحدث كل ثانيتين', style: theme.textTheme.bodyMedium),
                ],
              ),
              _buildConnectionStatusWidget(connectionStatus),
            ],
          ),
          Gap(25),
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 120,
                  child: CustomPaint(
                    painter: _GaugePainter(
                      percentage: sweepPercentage,
                      arcColor: const Color(0xFFF57C00),
                      backgroundColor: const Color(0xFFECEFF1),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 5,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatNumber(currentWatts.toInt()),
                        style: const TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF57C00),
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'واط الآن',
                        style: TextStyle(
                          color: Color(0xFF78909C),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    final String text = number.toString();
    final buffer = StringBuffer();

    const englishToArabic = {
      '0': '٠', '1': '١', '2': '٢', '3': '٣', '4': '٤',
      '5': '٥', '6': '٦', '7': '٧', '8': '٨', '9': '٩'
    };

    for (int i = 0; i < text.length; i++) {
      if (i > 0 && (text.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(englishToArabic[text[i]] ?? text[i]);
    }
    return buffer.toString();
  }

  Widget _buildConnectionStatusWidget(String status) {
    Color bgColor;
    Color dotColor;
    String text;

    if (status == 'checking') {
      bgColor = const Color(0xFFFFF3E0);
      dotColor = Colors.orange;
      text = 'جاري التحقق';
    } else if (status == 'connected') {
      bgColor = const Color(0xFFE8F5E9);
      dotColor = Colors.green;
      text = 'متصل';
    } else {
      bgColor = const Color(0xFFFFEBEE);
      dotColor = Colors.red;
      text = 'منفصل';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 3.5, backgroundColor: dotColor),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: dotColor,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double percentage;
  final Color arcColor;
  final Color backgroundColor;

  _GaugePainter({
    required this.percentage,
    required this.arcColor,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double strokeWidth = 14.0;
    final Offset center = Offset(size.width / 2, size.height);
    final double radius = size.width / 2 - strokeWidth / 2;

    final Paint bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi,
      false,
      bgPaint,
    );

    if (percentage > 0) {
      final Paint activePaint = Paint()
        ..color = arcColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        math.pi,
        math.pi * percentage,
        false,
        activePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) {
    return oldDelegate.percentage != percentage ||
        oldDelegate.arcColor != arcColor ||
        oldDelegate.backgroundColor != backgroundColor;
  }
}
