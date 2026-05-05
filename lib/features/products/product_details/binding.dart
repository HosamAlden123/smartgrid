import 'package:get/get.dart';

import 'controller.dart';
import 'models/nav.dart';

class ProductDetailsPageBinding extends Bindings {
  @override
  void dependencies() {
    assert(Get.arguments is ProductDetailsPageNav);

    Get.put(
      ProductDetailsPageController(nav: Get.arguments),
      tag: "${Get.arguments.id}",
    );
  }
}
