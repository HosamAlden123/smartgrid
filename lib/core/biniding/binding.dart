import 'package:get/get.dart';
import '../config/app_builder.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {

    // تسجيل الخدمات العامة
    Get.put(AppBuilder(), permanent: true);

  }
}