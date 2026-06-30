import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../core/routes/routes.dart';
import '../../core/style/repo.dart';

class DeviceSetupPage extends StatelessWidget {
  DeviceSetupPage({super.key});

  final deviceIdCtrl = TextEditingController();
  final isLoading = false.obs;
  final _db = FirebaseDatabase.instance.ref();

  Future<void> linkDevice() async {
    final deviceId = deviceIdCtrl.text.trim().toUpperCase();

    if (deviceId.isEmpty) {
      Get.snackbar('خطأ', 'أدخل رقم القطعة',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    isLoading.value = true;

    // تأكد إن الـ ID موجود بالـ devices
    final deviceSnap = await _db.child('devices/$deviceId').get();
    if (!deviceSnap.exists) {
      isLoading.value = false;
      Get.snackbar('خطأ', 'رقم القطعة غير صحيح',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    final uid = FirebaseAuth.instance.currentUser!.uid;

    // خزّن بالمكانين
    await _db.child('users/$uid/deviceId').set(deviceId);
    await _db.child('devices/$deviceId').update({
      'status': 'assigned',
      'ownerUid': uid,
    });

    isLoading.value = false;

    Get.offAllNamed(Pages.home.value);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4CA9DF), Color(0xFFE48E5C)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: StyleRepo.lightBackground,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text('ربط القطعة',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo')),
                const SizedBox(height: 8),
                const Text('أدخل رقم القطعة المكتوب على الملصق',
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 20),
                TextField(
                  controller: deviceIdCtrl,
                  textAlign: TextAlign.center,
                  textCapitalization: TextCapitalization.characters,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4),
                  decoration: InputDecoration(
                    hintText: 'SG-001',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Obx(() => SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: isLoading.value ? null : linkDevice,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: StyleRepo.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('ربط القطعة',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                  ),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}