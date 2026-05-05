import 'package:get/get.dart';

import '../../../core/config/app_builder.dart';
import '../../../core/routes/routes.dart';

class SplashPageController extends GetxController {

  Future<void> gotopagenext() async {
    // await Get.put(AppBuilder()).init();
    await Future.delayed(Duration(seconds: 2));
     Get.offAllNamed(Pages.login.value);
  }

  @override
  void onInit() {
    gotopagenext();
    super.onInit();
  }
}
