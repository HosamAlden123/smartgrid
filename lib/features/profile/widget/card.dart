//
//
// import 'package:flutter/material.dart';
//
// import '../../../core/style/repo.dart';
//
// class Card extends StatelessWidget {
//   final Widget child;
//   const Card({required this.child});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Theme.of(context).colorScheme.primary,
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(color: StyleRepo.border),
//         boxShadow: [
//           BoxShadow(
//             color: StyleRepo.primary.withOpacity(0.06),
//             blurRadius: 24,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }
// }