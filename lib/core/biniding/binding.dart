import 'package:get/get.dart';
import '../config/app_builder.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AppBuilder(), permanent: true);
  }
}