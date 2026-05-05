import 'package:flutter/material.dart';

import '../../../core/style/repo.dart';

class PillSwitch extends StatelessWidget {
  final bool value;
  const PillSwitch({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48, height: 28,
      decoration: BoxDecoration(
        color: value ? StyleRepo.primary : StyleRepo.muted,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            top: 2,
            right: value ? 2 : 22,
            child: Container(
              width: 24, height: 24,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
