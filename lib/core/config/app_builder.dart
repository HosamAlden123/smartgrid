import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../routes/routes.dart';
import '../services/firebase_messaging/firebase_messaging.dart';
import '../services/rest_api/rest_api.dart';
import 'roles.dart';

const String kStorageApp = "app_1";

class AppBuilder extends GetxService {
  final GetStorage _box = GetStorage(kStorageApp);

  late Roles role;
  String? token;

  void setRole(Roles role) {
    _box.write("role", role.value);
    this.role = role;
  }

  void setToken(String? token) {
    if (token == null) {
      _box.remove("token");
    } else {
      _box.write("token", token);
    }
    this.token = token;
    APIService.instance.setToken(token);
  }

  Future<void> _loadUserData() async {
    await _box.initStorage;

    final deviceId = GetStorage().read<String>('device_id');
    if (deviceId != null && deviceId.isNotEmpty) {
      role = Roles.registeredUser;
    } else {
      role = Roles.unregisteredUser;
    }
    token = null;
    log(role.toString());
  }

  Future<void> logout() async {
    await GoogleSignIn().signOut();
    await FirebaseAuth.instance.signOut();
    await GetStorage().erase();
    setRole(Roles.unregisteredUser);
    setToken(null);
    Get.offAllNamed(Pages.login.value);
  }

  Future<void> init() async {
    await _loadUserData();

    Get.put(
      APIService(
        token: token,
        language: 'ar',
      ),
    );

    await FirebaseMessagingService.init();

    Get.offAllNamed(role.landingPage.value);
  }
}
