import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/config/app_builder.dart';
import '../../../core/config/roles.dart';
import '../../../core/services/rest_api/api_service.dart';
import '../../../core/services/rest_api/constants/end_points.dart';
import '../../../core/services/rest_api/models/request.dart';
import '../../../core/services/rest_api/models/response_model.dart';
import '../../../core/utils/validator.dart';
import '../../../core/widgets/loading/loading.dart';

class LoginPageController extends GetxController {
  AppBuilder appBuilder = Get.find();

  final formKey = GlobalKey<FormState>();

  late TextEditingController name, phone, governorate, city;

  @override
  void onInit() {
    name = TextEditingController();
    phone = TextEditingController();
    governorate = TextEditingController();
    city = TextEditingController();
    super.onInit();
  }

  String? validateNameField(String? value) {
    return Validator.validateName(value);
  }

  String? validatePhoneField(String? value) {
    return Validator.validatePhoneNumber(value);
  }

  String? validateGovernorateField(String? value) {
    return Validator.validateGovernorate(value);
  }

  @override
  void onClose() {
    name.dispose();
    phone.dispose();
    governorate.dispose();
    city.dispose();
    super.onClose();
  }
}
