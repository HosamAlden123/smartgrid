import 'package:get/get.dart';

import '../../../core/config/app_builder.dart';


class SplashPageController extends GetxController {

  Future<void> gotopagenext() async {
     await Future.delayed(Duration(seconds: 2));
     await Get.find<AppBuilder>().init();
  }

  @override
  void onInit() {
    gotopagenext();
    super.onInit();
  }
}
