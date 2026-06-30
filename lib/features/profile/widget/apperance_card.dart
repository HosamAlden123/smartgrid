import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smartgridnew/features/profile/widget/pill_switch.dart';

import '../../../core/assets/assets.gen.dart';
import '../../../core/style/repo.dart';
import 'icon_badge.dart';

class AppearanceCard extends StatelessWidget {
  const AppearanceCard();

  @override
  Widget build(BuildContext context) {
    const isDark = true;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Align(
              alignment: Alignment.centerRight,
              child: Text('المظهر',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            const Gap(12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: StyleRepo.secondary.withOpacity(0.6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                   IconBadge(icon: Assets.icons.moon.svg()),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:  [
                        Text('الوضع الليلي',
                            style: Theme.of(context).textTheme.bodyMedium),
                        SizedBox(height: 2),
                        Text('غير مفعّل',
                            style: TextStyle(
                                fontSize: 12, color: StyleRepo.primary)),
                      ],
                    ),
                  ),
                  const PillSwitch(value: isDark),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}