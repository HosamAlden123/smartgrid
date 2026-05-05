

import 'package:SmartGrid/features/divices/widget/CalculatorCard.dart';
import 'package:SmartGrid/features/divices/widget/devicescard.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';


import '../../core/assets/assets.gen.dart';
import '../profile/controller.dart';
import 'controller.dart';



class DevicesPage extends StatelessWidget {
  const DevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = Get.put(DevicesController());
    final s = Get.put(SettingsController());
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
        padding: EdgeInsets.all(6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DevicesCard(),
            Gap(16),
            CalculatorCard(controller: c, settings: s),
          ],
        ),
      ),
    );
  }
}







