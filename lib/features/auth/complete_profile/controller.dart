import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../core/routes/routes.dart';

class CompleteProfileController extends GetxController {
  final formKey = GlobalKey<FormState>();

  late TextEditingController name;
  late TextEditingController phone;
  late TextEditingController city;
  late TextEditingController deviceId;
  late TextEditingController governorateCtrl;

  final governorate = ''.obs;
  final isLoading = false.obs;

  static const List<String> governorates = [
    'دمشق',
    'ريف دمشق',
    'حلب',
    'حمص',
    'حماة',
    'اللاذقية',
    'طرطوس',
    'إدلب',
    'دير الزور',
    'الرقة',
    'الحسكة',
    'القنيطرة',
    'السويداء',
    'درعا',
  ];

  @override
  void onInit() {
    super.onInit();
    final user = FirebaseAuth.instance.currentUser;
    name = TextEditingController(text: user?.displayName ?? '');
    phone = TextEditingController();
    city = TextEditingController();
    deviceId = TextEditingController();
    governorateCtrl = TextEditingController();
    ever(governorate, (val) => governorateCtrl.text = val);
  }

  String? validateNotEmpty(String? v, String errorMsg) {
    if (v == null || v.trim().isEmpty) return errorMsg;
    return null;
  }

  String? validatePhone(String? v) {
    if (v == null || v.trim().isEmpty) return 'الرجاء إدخال رقم الهاتف';
    final clean = v.trim().replaceAll(RegExp(r'\D'), '');
    if (clean.length != 9 || !clean.startsWith('9')) {
      return 'أدخل رقم سوري صحيح (9 أرقام تبدأ بـ 9)';
    }
    return null;
  }

  Future<void> saveAndContinue() async {
    if (!formKey.currentState!.validate()) return;
    if (governorate.value.isEmpty) {
      Get.snackbar(
        'خطأ',
        'الرجاء اختيار المحافظة',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    final devId = deviceId.text.trim().toUpperCase();

    try {
      final snap = await FirebaseDatabase.instance
          .ref()
          .child('readings/$devId')
          .get();

      if (!snap.exists) {
        isLoading.value = false;
        Get.snackbar(
          'خطأ',
          'رقم الجهاز غير موجود، تأكد من الرقم',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      final user = FirebaseAuth.instance.currentUser!;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .set({
        'name': name.text.trim(),
        'email': user.email,
        'phone': '+963${phone.text.trim()}',
        'governorate': governorate.value,
        'city': city.text.trim(),
        'deviceId': devId,
        'photoUrl': user.photoURL,
        'createdAt': FieldValue.serverTimestamp(),
      });

      GetStorage().write('device_id', devId);

      isLoading.value = false;
      Get.offAllNamed(Pages.home.value);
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

  @override
  void onClose() {
    name.dispose();
    phone.dispose();
    city.dispose();
    deviceId.dispose();
    governorateCtrl.dispose();
    super.onClose();
  }
}