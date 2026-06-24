import 'dart:developer';

import 'package:SmartGrid/core/config/roles.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';



import '../../firebase_options.dart';

import '../routes/routes.dart';
import '../services/firebase_messaging/firebase_messaging.dart';
import '../services/rest_api/rest_api.dart';

const String kStorageApp = "app_3";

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
    role = Roles.fromString(_box.read("role"));
    token = _box.read("token");
    // setRole(Roles.unregisteredUser);
    log(role.toString());
  }

  Future<void> logout() async {
    await 2.seconds.delay();
    setRole(Roles.unregisteredUser);
    setToken(null);
    Get.offAllNamed(role.landingPage.value);
  }

  Future<void> init() async {
    try {
      log('AppBuilder: Starting initialization...');

      await _loadUserData();
      log('AppBuilder: User data loaded, role=$role');

      Get.put(
        APIService(
          token: token,
          language: 'ar',
        ),
      );
      log('AppBuilder: APIService initialized');

      // Initialize Firebase with error handling
      try {
        final app = await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
        log("Firebase app: $app");
      } catch (e) {
        log('Firebase initialization failed: $e');
        // Continue without Firebase
      }

      // Initialize Firebase Messaging with error handling
      try {
        await FirebaseMessagingService.init();
        log('Firebase Messaging initialized');
      } catch (e) {
        log('Firebase Messaging initialization failed: $e');
        // Continue without FCM
      }

      log('AppBuilder: Navigating to ${role.landingPage.value}');
      Get.offAllNamed(role.landingPage.value);
    } catch (e, stackTrace) {
      log('AppBuilder init error: $e');
      log('Stack trace: $stackTrace');
      // Fallback: navigate to login if anything fails
      Get.offAllNamed(role.landingPage.value);
    }
  }

}