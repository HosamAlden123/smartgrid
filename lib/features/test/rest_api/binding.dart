import 'package:get/get.dart';

import 'controller.dart';

class RestAPIPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(RestAPIPageController());
  }
}
