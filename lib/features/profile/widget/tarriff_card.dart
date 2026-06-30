import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../core/assets/assets.gen.dart';
import '../../../core/style/repo.dart';
import '../../app/home/controller.dart';
import 'icon_badge.dart';
import 'num_filld.dart';
import 'save_button.dart';

class TariffCard extends StatefulWidget {
  const TariffCard({super.key});

  @override
  State<TariffCard> createState() => _TariffCardState();
}

class _TariffCardState extends State<TariffCard> {
  final _priceController = TextEditingController();
  String _currentPrice = '---';
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadPrice();
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _loadPrice() async {
    // 1. Try GetStorage first (fast, no network)
    final stored = GetStorage().read<double>('price_per_kwh');
    if (stored != null) {
      final priceStr = stored % 1 == 0
          ? stored.toInt().toString()
          : stored.toStringAsFixed(2);
      _priceController.text = priceStr;
      if (mounted) setState(() => _currentPrice = priceStr);
      return;
    }

    // 2. Fallback to Firestore
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return;
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();
      final raw = doc.data()?['pricePerKwh'];
      if (raw != null) {
        final priceDouble = (raw as num).toDouble();
        GetStorage().write('price_per_kwh', priceDouble);
        final priceStr = priceDouble % 1 == 0
            ? priceDouble.toInt().toString()
            : priceDouble.toStringAsFixed(2);
        _priceController.text = priceStr;
        if (mounted) setState(() => _currentPrice = priceStr);
      }
    } catch (_) {}
  }

  Future<void> _save() async {
    final text = _priceController.text.trim();
    final price = double.tryParse(text);
    if (price == null || price <= 0) {
      Get.snackbar(
        'خطأ',
        'الرجاء إدخال سعر صحيح',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: StyleRepo.error.withValues(alpha:0.9),
        colorText: Colors.white,
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .update({'pricePerKwh': price});
      }
      GetStorage().write('price_per_kwh', price);

      if (Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().fetchSevenDayStats();
      }

      final priceStr =
          price % 1 == 0 ? price.toInt().toString() : price.toStringAsFixed(2);
      setState(() {
        _currentPrice = priceStr;
        _isSaving = false;
      });
      Get.snackbar(
        'تم',
        'تم حفظ السعر بنجاح',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: StyleRepo.success.withValues(alpha:0.9),
        colorText: Colors.white,
      );
    } catch (_) {
      setState(() => _isSaving = false);
      Get.snackbar(
        'خطأ',
        'فشل حفظ السعر، تحقق من الاتصال',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: StyleRepo.error.withValues(alpha:0.9),
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                IconBadge(icon: Assets.icons.wallet.svg()),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('سعر الكيلوواط ساعة',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 2),
                      Text(
                          'يختلف بين المولّدات ومزوّدي الخدمة — حدّده ليطابق فاتورتك',
                          style: TextStyle(
                              fontSize: 12, color: StyleRepo.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: NumField(
                    suffix: 'ل.س / ك.و.س',
                    initial: '800',
                    controller: _priceController,
                  ),
                ),
                const SizedBox(width: 8),
                _isSaving
                    ? const SizedBox(
                        width: 48,
                        height: 48,
                        child: Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          ),
                        ),
                      )
                    : SaveBtn(onTap: _save),
              ],
            ),
            const SizedBox(height: 12),
            RichText(
              textDirection: TextDirection.rtl,
              text: TextSpan(
                style: const TextStyle(fontSize: 12, color: StyleRepo.grey),
                children: [
                  const TextSpan(text: 'السعر الحالي: '),
                  TextSpan(
                      text: _currentPrice,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: StyleRepo.black)),
                  const TextSpan(text: ' ل.س لكل ك.و.س'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
