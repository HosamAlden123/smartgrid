import 'package:flutter/material.dart';

import '../../../core/style/repo.dart';

class IconBadge extends StatelessWidget {
  final Widget icon;
  final Color color;
  const IconBadge({required this.icon, this.color = StyleRepo.primary});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40, height: 40,
      decoration: BoxDecoration(
        color: color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: icon,
      ),
    );
  }
}
