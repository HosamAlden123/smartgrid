import 'package:get/get.dart';


import '../config/app_builder.dart';
import '../config/roles.dart';

class BlockGuestMiddleWare extends GetMiddleware {
  @override
  GetPage<dynamic>? onPageCalled(GetPage<dynamic>? page) {
    AppBuilder appBuilder = Get.find();
    if (appBuilder.role == Roles.guest) {
      return null;
    }
    return page;
  }
}
