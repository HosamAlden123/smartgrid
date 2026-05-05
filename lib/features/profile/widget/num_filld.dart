import 'package:flutter/material.dart';

import '../../../core/style/repo.dart';

class NumField extends StatelessWidget {
  final String suffix;
  final String initial;
  const NumField({required this.suffix, required this.initial});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: StyleRepo.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: StyleRepo.border),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: TextEditingController(text: initial),
              keyboardType: TextInputType.number,
              textDirection: TextDirection.ltr,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFeatures: [FontFeature.tabularFigures()]),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
          Text(suffix,
              style: const TextStyle(
                  fontSize: 12, color: StyleRepo.black)),
        ],
      ),
    );
  }
}