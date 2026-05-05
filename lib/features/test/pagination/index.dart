// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../core/services/state_management/obs_builder.dart';
// import 'controller.dart';
//
// class PaginationTest extends GetView<PaginationTestController> {
//   const PaginationTest({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Pagination Test")),
//       body: ObsBuilder(
//         obs: controller.products,
//         errorBuilder: (context, error) => Center(child: Icon(Icons.error)),
//         loadingBuilder: (context) => Center(child: CircularProgressIndicator()),
//         builder: (context, products) {
//           return Column(
//             children: [
//               Expanded(
//                 child: ListView.separated(
//                   itemCount: products.length,
//                   separatorBuilder: (_, _) => Divider(),
//                   itemBuilder: (context, index) {
//                     return ListTile(title: Text(products[index].name));
//                   },
//                 ),
//               ),
//               // the next page
//               ObsBuilder(
//                 obs: controller.nextPage,
//                 builder: (_, _) => SizedBox(),
//                 errorBuilder: (context, error) => Row(
//                   children: [
//                     Text(error),
//                     IconButton(
//                       onPressed: () => controller.refreshCurrentPage(),
//                       icon: Icon(Icons.refresh),
//                     ),
//                   ],
//                 ),
//                 loadingBuilder: (context) => CircularProgressIndicator(),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
