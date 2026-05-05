import 'package:SmartGrid/core/assets/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/style/repo.dart';

import 'notif_Row.dart';

class NotificationsCard extends StatelessWidget {
  const NotificationsCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:  [
            Align(
              alignment: Alignment.centerRight,
              child: Text('التنبيهات',
                  style: Theme.of(context).textTheme.titleMedium),
            ),
            Gap(12),
            NotifRow(
                icon: Assets.icons.notifications.svg(),
                title: 'تنبيهات الاستهلاك',
                subtitle: 'عند تجاوز 40% من المعدل'),
            Divider(height: 1, color: StyleRepo.border),
            NotifRow(
                icon: Assets.icons.zap.svg(),
                title: 'تنبيهات الذروة',
                subtitle: 'إشعار قبل ساعات الذروة'),
          ],
        ),
      ),
    );
  }
}
