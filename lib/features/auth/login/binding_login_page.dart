

import 'package:get/get.dart';


import 'controller.dart';

class BindingLoginPage extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginPageController>(() => LoginPageController());
  }
}
