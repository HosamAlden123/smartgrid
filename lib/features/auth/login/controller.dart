import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../core/routes/routes.dart';

class LoginPageController extends GetxController {
  final isLoading = false.obs;

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;

      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        isLoading.value = false;
        Get.snackbar(
          'تنبيه',
          'تم إلغاء تسجيل الدخول',
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) {
        isLoading.value = false;
        return;
      }

      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      isLoading.value = false;

      if (doc.exists) {
        final deviceId = doc.data()?['deviceId'] as String?;
        if (deviceId != null && deviceId.isNotEmpty) {
          GetStorage().write('device_id', deviceId);
          Get.offAllNamed(Pages.home.value);
          return;
        }
      }

      Get.offAllNamed(Pages.completeProfile.value);
    } on PlatformException {
      isLoading.value = false;
      Get.snackbar(
        'خطأ',
        'تعذر الاتصال، تحقق من الإنترنت',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } catch (_) {
      isLoading.value = false;
      Get.snackbar(
        'خطأ',
        'تعذر الاتصال، تحقق من الإنترنت',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}