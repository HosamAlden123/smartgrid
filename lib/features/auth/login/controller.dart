import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/config/app_builder.dart';
import '../../../core/config/roles.dart';
import '../../../core/services/rest_api/api_service.dart';
import '../../../core/services/rest_api/constants/end_points.dart';
import '../../../core/services/rest_api/models/request.dart';
import '../../../core/services/rest_api/models/response_model.dart';
import '../../../core/widgets/loading/loading.dart';

class LoginPageController extends GetxController {
  AppBuilder appBuilder = Get.find();

  final formKey = GlobalKey<FormState>();

  late TextEditingController phone, password;

  @override
  void onInit() {
    phone = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    Loading.show();

    await 2.delay();

    ResponseModel response = await APIService.instance.request(
      Request(
        endPoint: EndPoints.login,
        method: RequestMethod.post,
        copyHeader: {"Success": true},
        body: {"phone": phone.text, "password": password.text},
      ),
    );

    Loading.close();

    if (response.success) {
      appBuilder.setToken(response.data['access_token']);
      appBuilder.setRole(Roles.registeredUser);
      Get.offAllNamed(appBuilder.role.landingPage.value);
    } else {
      Get.snackbar("Failure", response.message);
    }
  }

  Future<void> loginAsGuest() async {
    await 2.delay();
    appBuilder.setRole(Roles.guest);
    Get.offAllNamed(appBuilder.role.landingPage.value);
  }
}
