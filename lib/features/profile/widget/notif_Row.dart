


import 'package:SmartGrid/features/profile/widget/pill_switch.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../core/style/repo.dart';

class NotifRow extends StatelessWidget {
  final Widget icon;
  final String title;
  final String subtitle;
  const NotifRow(
      {required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: StyleRepo.grey.shade200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: icon,
            ),
          ),
         Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: Theme.of(context).textTheme.bodyMedium),
                Gap(2),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: StyleRepo.grey)),
              ],
            ),
          ),
          const PillSwitch(value: false),
        ],
      ),
    );
  }
}
