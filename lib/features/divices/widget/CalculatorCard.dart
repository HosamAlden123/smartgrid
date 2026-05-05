import 'package:SmartGrid/features/divices/controller.dart';
import 'package:SmartGrid/features/divices/widget/NumberField.dart';
import 'package:SmartGrid/features/divices/widget/sectioncard.dart';
import 'package:SmartGrid/features/profile/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import 'Result.dart';
import 'functionflm.dart';

class CalculatorCard extends StatelessWidget {
  final DevicesController controller;
  final SettingsController settings;
  const CalculatorCard({required this.controller, required this.settings});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SectionCard(
      icon: Icons.calculate_rounded,
      iconColor: theme.colorScheme.tertiary,
      title: 'حاسبة الاستهلاك',
      child: Column(
        children: [
          Row(children: [
            Expanded(
              child: NumberField(
                label: 'التيار (أمبير)',
                suffix: 'A',
                initial: controller.amps.value,
                stream: controller.amps,
                onChanged: (v) => controller.amps.value = v,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: NumberField(
                label: 'ساعات التشغيل',
                suffix: 'ساعة',
                initial: controller.hours.value,
                stream: controller.hours,
                onChanged: (v) => controller.hours.value = v,
              ),
            ),
          ]),
          const SizedBox(height: 16),
          Obx(() {
            final energy = controller.energyKwh;
            final cost = (energy * settings.tariffSypPerKwh.value).round();
            return Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color(0xFF3FB3E8), Color(0xFF2563EB)],
                ),
              ),
              child: Row(
                children: [
                  Expanded(child: Result(
                    label: 'الطاقة المستهلكة',
                    value: '${fmt(energy, 3)} ك.و.س',
                  )),
                  Expanded(child: Result(
                    label: 'التكلفة التقديرية',
                    value: '${fmtInt(cost)} ل.س',
                  )),
                ],
              ),
            );
          }),
          const SizedBox(height: 12),
          Obx(() => Text(
            'الصيغة: الأمبير × 220 فولت × الساعات ÷ 1000 — '
                'التعرفة المُستخدمة: ${fmtInt(settings.tariffSypPerKwh.value.round())} ل.س/ك.و.س',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant),
          )),
        ],
      ),
    );
  }
}