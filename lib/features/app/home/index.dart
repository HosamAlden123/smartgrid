
import 'package:SmartGrid/features/app/home/widgets/custom_card.dart';
import 'package:SmartGrid/features/app/home/widgets/index.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../core/assets/assets.gen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding:  EdgeInsets.symmetric(vertical: 8.0,horizontal: 10),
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
             Gap(10),
            InstantConsumptionCard(),
             Gap(10),
            CustomCard(data: "إجمالي اليوم",des: "25.9 ك.و.س",icons: Assets.icons.activityBadge1.svg()),
            CustomCard(data: "متوسط اخر 7 أيام ",des: "25.9 ك.و.س / يوم",icons: Assets.icons.trendingUp.svg()),
            CustomCard(data: "الفاتورة المتوقعة هذا الشهر ",des: " ل.س 685.24",icons: Assets.icons.receipt.svg()),
          ],
        ),
      ),
    );
  }
}
