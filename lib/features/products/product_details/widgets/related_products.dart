import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../controller.dart';

class RelatedProducts extends GetView<ProductDetailsPageController> {
  final String controllerTag;
  const RelatedProducts({super.key, required this.controllerTag});

  @override
  String? get tag => controllerTag;

  @override
  Widget build(BuildContext context) {
    return const SizedBox();
  }
}
