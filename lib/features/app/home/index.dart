import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../core/assets/assets.gen.dart';
import 'controller.dart';
import 'widgets/custom_card.dart';
import 'widgets/index.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 10),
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
                Text("Smart Grid", style: theme.textTheme.bodyLarge),
                Gap(2),
                Text("شبكة ذكية للطاقة", style: theme.textTheme.bodyMedium),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Gap(10),
            Obx(
              () => InstantConsumptionCard(
                currentWatts: controller.activePower.value,
                maxWattsLimit: 10000,
                connectionStatus: controller.connectionStatus.value,
              ),
            ),
            Gap(10),
            Obx(
              () => CustomCard(
                data: "الأمبير",
                des: controller.current.value,
                icons: Icon(
                  Icons.electric_bolt,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            Obx(
              () => CustomCard(
                data: "الفولت",
                des: controller.voltage.value,
                icons: Icon(
                  Icons.bolt,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            Obx(
              () => CustomCard(
                data: "إجمالي اليوم",
                des: controller.dailyConsumption.value,
                icons: Assets.icons.activityBadge1.svg(),
              ),
            ),
            Obx(
              () => CustomCard(
                data: "متوسط اخر 7 أيام ",
                des: controller.averageConsumption.value,
                icons: Assets.icons.trendingUp.svg(),
              ),
            ),
            Obx(
              () => CustomCard(
                data: "الفاتورة المتوقعة هذا الشهر ",
                des: controller.expectedMonthlyBill.value,
                icons: Assets.icons.receipt.svg(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
