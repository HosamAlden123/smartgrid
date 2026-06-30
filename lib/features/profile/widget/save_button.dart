import 'package:flutter/material.dart';

import '../../../core/style/repo.dart';

class SaveBtn extends StatelessWidget {
  final VoidCallback? onTap;
  const SaveBtn({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: StyleRepo.primary,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.center,
        child: Text('حفظ', style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}
