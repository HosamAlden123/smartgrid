import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:smartgridnew/features/divices/widget/sectioncard.dart';


import '../controller.dart';
import 'functionflm.dart' show fmt;

class DevicesCard extends StatelessWidget {

   const DevicesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DevicesController());
    final theme = Theme.of(context);
    return SectionCard(
      icon: Icons.memory_rounded,
      iconColor: theme.colorScheme.primary,
      title: 'الأجهزة الشائعة',
      child: Column(
        children: [
          Text(
            'اضغط على أي جهاز لتعبئة قيمة التيار في الحاسبة تلقائياً.',
            style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant),
          ),
          Gap(8),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Column(
              children: [
                Container(
                  color: theme.colorScheme.surfaceContainerHighest,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text('اسم الجهاز',
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onSurfaceVariant,
                            )),
                      ),
                      Text('التيار (أمبير)',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurfaceVariant,
                          )),
                    ],
                  ),
                ),
                ...List.generate(controller!.devices.length, (i) {
                  final d = controller?.devices[i];
                  final isEven = i.isEven;
                  return InkWell(
                    onTap: () => controller?.pickDevice(d),
                    child: Container(
                      color: isEven
                          ? theme.colorScheme.outlineVariant
                          : theme.colorScheme.surfaceContainerLow,
                      padding:  EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(d!.name,
                                style:  TextStyle(
                                    fontWeight: FontWeight.w600)),
                          ),
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text(
                              '${fmt(d.amps)} A',
                              style:  TextStyle(
                                fontFeatures: [FontFeature.tabularFigures()],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          Gap(8),
        ],
      ),
    );
  }
}
