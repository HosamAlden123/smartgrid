import 'package:SmartGrid/features/profile/widget/pill_switch.dart';
import 'package:SmartGrid/features/profile/widget/save_button.dart';
import 'package:SmartGrid/features/profile/widget/type_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/assets/assets.gen.dart';
import '../../../core/style/repo.dart';

import 'icon_badge.dart';
import 'num_filld.dart';

class LimitCard extends StatelessWidget {
  const LimitCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                 IconBadge(icon: Assets.icons.peakClock.svg()),
                Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:  [
                      Text('إدارة الحد',
                          style: Theme.of(context).textTheme.titleMedium),
                      SizedBox(height: 2),
                      Text('حدّد سقف استهلاكك الشهري',
                          style: TextStyle(
                              fontSize: 12, color: StyleRepo.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const Gap(16),
             Align(
              alignment: Alignment.centerRight,
              child: Text('نوع الحد',
                  style: Theme.of(context).textTheme.bodyMedium),
            ),
            const Gap(8),
            Row(
              children:  [
                Expanded(
                    child: TypeButton(
                        active: true,
                        title: 'حسب الاستهلاك',
                        subtitle: 'ك.و.س')),
                SizedBox(width: 8),
                Expanded(
                    child: TypeButton(
                        active: true,
                        title: 'حسب التكلفة',
                        subtitle: 'ليرة سورية')),
              ],
            ),
           Gap(12),
             Align(
              alignment: Alignment.centerRight,
              child: Text('الحد بالكيلوواط ساعة',
                  style: Theme.of(context).textTheme.bodyMedium),
            ),
            Gap(8),
            Row(
              children: [
                const Expanded(child: NumField(suffix: 'ك.و.س', initial: '300')),
                const Gap(8),
                SaveBtn(),
              ],
            ),
            const Gap(8),
            const Text('≈ 240,000 ل.س تقريباً',
                style:
                TextStyle(fontSize: 12, color: StyleRepo.black)),
            const Gap(16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: StyleRepo.secondary.withOpacity(0.6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:  [
                        Text('تنبيهي عند الاقتراب من الحد',
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 14
                            )),
                        SizedBox(height: 2),
                        Text('مفعّل',
                            style: TextStyle(
                                fontSize: 12, color: StyleRepo.grey)),
                      ],
                    ),
                  ),
                  const PillSwitch(value: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

