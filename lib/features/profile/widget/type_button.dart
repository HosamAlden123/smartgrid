

import 'package:SmartGrid/core/style/style.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/style/repo.dart';

class TypeButton extends StatelessWidget {
  final bool active;
  final String title;
  final String subtitle;
  const TypeButton(
      {required this.active, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: active ? StyleRepo.primary : StyleRepo.border,
          width: 2,
        ),
        color: active
            ? StyleRepo.primary.withOpacity(0.10)
            : Colors.transparent,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: active ? StyleRepo.primary : Theme.of(context).colorScheme.surface)),
          const Gap(2),
          Text(subtitle,
              style: const TextStyle(
                  fontSize: 12, color: StyleRepo.grey)),
        ],
      ),
    );
  }
}

