import 'package:SmartGrid/core/style/repo.dart';
import 'package:SmartGrid/features/analttics/widgets/background_chart.dart';
import 'package:SmartGrid/features/analttics/widgets/daily_chart.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../core/assets/assets.gen.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0,horizontal: 10),
              child: SizedBox(
                width: 42,
                height: 42,
                child: Assets.image.logo1.image(),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Smart Grid",
                  style: theme.textTheme.bodyLarge,
                ),
                Gap(2),
                Text(
                  "شبكة ذكية للطاقة",
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            BackgroundChart(widget:  BarChartSample3(
              serverDays: ['السبت', 'الاحد', 'الأثنين', 'الثلاثاء', 'الاربعاء', 'الخميس', 'الجمعة'],
              serverValues: [50.0, 10.5, 20.0, 27.1, 32.5, 70.2, 15.0],
            ),data:"الأستهلاك اليومي (اخر 7 أيام )", des: "184.6 ك.وٍ.س _ 147.696 ل.س "),
            BackgroundChart(widget:  BarChartSample3(
              serverDays: ['الاسبوع 1', 'الاسبوع 2', 'الاسبوع 3', 'الاسبوع 4'],
              serverValues: [26.0, 24.5, 28.0, 22.1],
            ),data:"الأستهلاك الأسبوعي (اخر 4 أسابيع )", des: "745.6 ك.وٍ.س _ 569.696 ل.س "
            ),
            BackgroundChart(widget:  BarChartSample3(
              serverDays: ['كانون الاول ', 'شباط ', 'اذار ', 'نيسان ','أيار','حزيران'],
              serverValues: [40.0, 38.5, 28.0, 22.1,50,60,],
            ),data:"الأستهلاك الأشهري (اخر 6 أشهر )", des: "1000.6 ك.وٍ.س _ 8000.696 ل.س "
            ),
             Gap(8),
            BackgroundChart(data: "أعلى ساعة استهلاكاً اليوم",des: "الساعة التي يُنصح بتجنّب تشغيل الأجهزة الكبيرة فيها", height: 250,
               widget: Container(
                 margin: EdgeInsets.all(15),
                 width: double.infinity,
                 height: 100,
                 decoration: BoxDecoration(
                   borderRadius: BorderRadiusGeometry.circular(25),
                   border: Border.all(width: 1,color: StyleRepo.border),
                   color: Theme.of(context).colorScheme.onPrimary,
                 ),
                 child: ListTile(
                   title: Text("ساعة الذروة"),
                    subtitle: Text("6:00"),
                    leading: Container(
                      padding: EdgeInsets.all(8),
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: StyleRepo.lightBackground.withAlpha(255),
                      ),
                      child: Assets.icons.flame.svg(),
                    ),
                     trailing: Padding(
                       padding:  EdgeInsets.symmetric(vertical: 8),
                       child: Column(
                         children: [
                           Text("الأستهلاك",style: Theme.of(context).textTheme.titleLarge),
                           Gap(4),
                           Text("1000 واط"),
                         ],
                       ),
                     ),
                 ),
               ),
            ),

            BackgroundChart(data: "سعر الكيلوواط ساعة الحالي", style: Theme.of(context).textTheme.bodyMedium, des: "٨ ل.س / ك.و.س",
             icon: Container(
                 padding: EdgeInsets.all(6),
                 width: 50,
                 height: 50,
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(30),
                   color: StyleRepo.lightBackground.withAlpha(255),
                 ),
               child: Center(child: Assets.icons.wallet.svg()),
             ),
             height: 150,
              widget: Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding:  EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: StyleRepo.grey.shade50,
                      minimumSize: Size(150, 8),
                      shape:RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      )
                    ),
                      onPressed: (){}, child: Text("تعديل من الأعدادات",style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: StyleRepo.primaryGlow,
                        fontSize: 14,
                      ),
                  ),),
                ),
              )),
          ],
        ),
      ),
    );
  }
}
