import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class InstantConsumptionCard extends StatelessWidget {
  final double currentWatts;
  final double maxWattsLimit;

  const InstantConsumptionCard({
    Key? key,
    this.currentWatts = 1056,
    this.maxWattsLimit = 3000,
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
                   Text(
                    'يتحدث كل ثانيتين',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: const [
                    CircleAvatar(radius: 3.5, backgroundColor: Colors.green),
                    SizedBox(width: 6),
                    Text(
                      'متصل',
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),


            ],
          ),

         Gap(25),

          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // رسم القوس الخلفي الرمادي والقوس الأمامي البرتقالي التفاعلي
                SizedBox(
                  width: 200,
                  height: 120, // منخفض الارتفاع لأن الرسم عبارة عن نصف دائرة علوي فقط
                  child: CustomPaint(
                    painter: _GaugePainter(
                      percentage: sweepPercentage,
                      arcColor: const Color(0xFFF57C00), // البرتقالي المتناسق مع الواجهة
                      backgroundColor: const Color(0xFFECEFF1), // خلفية القوس الرمادية
                    ),
                  ),
                ),

                // الأرقام الموضحة داخل القوس
                Positioned(
                  bottom: 5, // رفع الأرقام لتقبع في بؤرة القوس السفلى تماماً كالتصميم
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _formatNumber(currentWatts.toInt()), // تنسيق الرقم مع الفواصل
                        style: const TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF57C00), // نفس لون القوس البرتقالي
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

  // دالة لتحويل الأرقام العادية إلى تنسيق هندي/عربي مع فواصل (مثال: 1056 تصبح ١,٠٥٦)
  String _formatNumber(int number) {
    final String text = number.toString();
    final buffer = StringBuffer();

    // تحويل الأرقام الإنجليزية إلى الأرقام العربية المشرقية المستعملة في التصميم
    const englishToArabic = {
      '0': '٠', '1': '١', '2': '٢', '3': '٣', '4': '٤',
      '5': '٥', '6': '٦', '7': '٧', '8': '٨', '9': '٩'
    };

    for (int i = 0; i < text.length; i++) {
      // وضع فاصلة الآلاف إذا تطلب الأمر
      if (i > 0 && (text.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(englishToArabic[text[i]] ?? text[i]);
    }
    return buffer.toString();
  }
}

// =========================================================================
// الرسام المخصص لتصميم القوس الدائري كعداد الطاقة (Gauge Meter Painter)
// =========================================================================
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
    final double strokeWidth = 14.0; // سماكة خط القوس كالتصميم تماماً
    final Offset center = Offset(size.width / 2, size.height); // نقطة الارتكاز أسفل المنتصف
    final double radius = size.width / 2 - strokeWidth / 2;

    // 1. رسم القوس الخلفي الأساسي (الرمادي الخفيف الباهت)
    final Paint bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round; // حواف دائرية ناعمة لنهاية القوس

    // يبدأ الرسم من زاوية 180 درجة (اليسار) ويمتد بمقدار 180 درجة كاملة باتجاه اليمين
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi,
      false,
      bgPaint,
    );

    // 2. رسم القوس التفاعلي الملون (البرتقالي بناءً على الاستهلاك الحالي)
    if (percentage > 0) {
      final Paint activePaint = Paint()
        ..color = arcColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        math.pi,
        math.pi * percentage, // يتحرك بمقدار النسبة المئوية المحسوبة للواط الحالي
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