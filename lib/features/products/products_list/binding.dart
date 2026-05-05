import 'package:get/get.dart';

import 'controller.dart';

class ProductsListPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductsListPageController());
  }
}
