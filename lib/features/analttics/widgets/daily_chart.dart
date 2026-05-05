//
// import 'package:SmartGrid/core/style/repo.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
//
// class BarChartSample3 extends StatefulWidget {
//   const BarChartSample3({super.key});
//
//   @override
//   State<StatefulWidget> createState() => BarChartSample3State();
// }
//
// class BarChartSample3State extends State<BarChartSample3> {
//   int? touchedGroupIndex;
//
//   BarTouchData get barTouchData => BarTouchData(
//       enabled: true,
//       handleBuiltInTouches: false,
//       touchCallback: (event, response) {
//         setState(() {
//           final groupI = response?.spot?.touchedBarGroupIndex;
//           if (event.isInterestedForInteractions && groupI != null) {
//             touchedGroupIndex = groupI;
//           } else {
//             touchedGroupIndex = null;
//           }
//         });
//       });
//
//   Widget getTitles(double value, TitleMeta meta) {
//     final style = TextStyle(
//       color: StyleRepo.primary,
//       fontWeight: FontWeight.bold,
//       fontSize: 12,
//     );
//     String text = switch (value.toInt()) {
//       0 => 'الأسبوع 1',
//       1 => 'الأسبوع 2',
//       2 => 'الأسبوع 3',
//       3 =>  'الأسبوع 4 ',
//       _ => '',
//     };
//     return SideTitleWidget(
//       meta: meta,
//       space: 5,
//       child: Text(text, style: style),
//     );
//   }
//
//   FlTitlesData get titlesData => FlTitlesData(
//     show: true,
//     bottomTitles: AxisTitles(
//       sideTitles: SideTitles(
//         showTitles: true,
//         reservedSize: 30,
//         getTitlesWidget: getTitles,
//       ),
//     ),
//     leftTitles: const AxisTitles(
//       sideTitles: SideTitles(showTitles: false),
//     ),
//     topTitles: const AxisTitles(
//       sideTitles: SideTitles(showTitles: false),
//     ),
//     rightTitles: const AxisTitles(
//       sideTitles: SideTitles(showTitles: false),
//     ),
//   );
//
//   FlBorderData get borderData => FlBorderData(
//     show: false,
//   );
//
//   LinearGradient get _barsGradient => LinearGradient(
//     colors: [
//       StyleRepo.lightBackground,
//       StyleRepo.green,
//     ],
//     begin: Alignment.bottomCenter,
//     end: Alignment.topCenter,
//   );
//
//   List<BarChartGroupData> get barGroups =>
//       [8, 10, 14, 15, 13, 10, 16].asMap().entries.map((entry) {
//         int i = entry.key;
//         int value = entry.value;
//         final isTouched = i == touchedGroupIndex;
//         return BarChartGroupData(
//           x: i,
//           barRods: [
//             BarChartRodData(
//               toY: value.toDouble(),
//               gradient: _barsGradient,
//               label: BarChartRodLabel(
//                 text: value.toString(),
//                 style: TextStyle(
//                   color: StyleRepo.grey,
//                   fontWeight: FontWeight.bold,
//                   fontSize: isTouched ? 40 : 18,
//                 ),
//               ),
//             ),
//           ],
//         );
//       }).toList();
//
//   @override
//   Widget build(BuildContext context) {
//     return AspectRatio(
//       aspectRatio: 1.6,
//       child: BarChart(
//         duration: Duration(milliseconds: 100),
//         curve: Curves.easeOutQuad,
//         BarChartData(
//           barTouchData: barTouchData,
//           titlesData: titlesData,
//           borderData: borderData,
//           barGroups: barGroups,
//           gridData: const FlGridData(show: false),
//           alignment: BarChartAlignment.spaceAround,
//           maxY: 20,
//         ),
//       ),
//     );
//   }
// }
import 'dart:math'; // قمنا بإضافة هذه المكتبة لاستخدام دالة حساب القيمة العظمى
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BarChartSample3 extends StatefulWidget {
  final List<String> serverDays;
  final List<double> serverValues;

  const BarChartSample3({
    super.key,
    required this.serverDays,
    required this.serverValues,
  });

  @override
  State<StatefulWidget> createState() => BarChartSample3State();
}

class BarChartSample3State extends State<BarChartSample3> {
  int? touchedGroupIndex;

  BarTouchData get barTouchData => BarTouchData(
    enabled: true,
    handleBuiltInTouches: false,
    touchCallback: (event, response) {
      setState(() {
        final groupI = response?.spot?.touchedBarGroupIndex;
        if (event.isInterestedForInteractions && groupI != null) {
          touchedGroupIndex = groupI;
        } else {
          touchedGroupIndex = null;
        }
      });
    },
  );

  Widget getTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.blueGrey,
      fontWeight: FontWeight.bold,
      fontSize: 12,
    );

    int index = value.toInt();
    String text = '';

    if (index >= 0 && index < widget.serverDays.length) {
      text = widget.serverDays[index];
    }

    return SideTitleWidget(
      meta: meta,
      space: 4,
      child: Text(text, style: style),
    );
  }

  FlTitlesData get titlesData => FlTitlesData(
    show: true,
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 30,
        getTitlesWidget: getTitles,
      ),
    ),
    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
  );

  FlBorderData get borderData => FlBorderData(show: false);

  List<BarChartGroupData> get barGroups =>
      widget.serverValues.asMap().entries.map((entry) {
        int i = entry.key;
        double value = entry.value;
        final isTouched = i == touchedGroupIndex;
        return BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: value,
              color: const Color(0xFF00A8E8),
              width: 35,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
              label: BarChartRodLabel(
                text: value.toStringAsFixed(1),
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: isTouched ? 20 : 12,
                ),
              ),
            ),
          ],
        );
      }).toList();

  // ✨ دالة حساب السقف الذكي للمخطط ديناميكياً
  double _calculateMaxY() {
    if (widget.serverValues.isEmpty) return 30.0; // قيمة افتراضية إذا كانت المصفوفة فارغة

    // إيجاد أعلى قيمة موجودة في المصفوفة القادمة من السيرفر
    double maxValue = widget.serverValues.reduce(max);

    if (maxValue < 30) {
      return 30.0; // إذا كانت كل القيم صغيرة، اجعل السقف الافتراضي 30 ليبقى المخطط جميلاً
    }

    // إذا كانت القيمة أكبر من 30، نضربها بـ 1.25 (أي زيادة 25% كمساحة أمان علوية للأرقام الملموسة واللمس)
    return maxValue * 1.25;
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.6,
      child: BarChart(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOutQuad,
        BarChartData(
          barTouchData: barTouchData,
          titlesData: titlesData,
          borderData: borderData,
          barGroups: barGroups,
          gridData: const FlGridData(show: false),
          alignment: BarChartAlignment.spaceAround,
          maxY: _calculateMaxY(), // 🚀 هنا تم استدعاء الدالة الديناميكية بدلاً من الرقم الثابت 30
        ),
      ),
    );
  }
}