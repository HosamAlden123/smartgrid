import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../core/routes/routes.dart';

class HomeController extends GetxController {
  final _db = FirebaseDatabase.instance.ref();

  final voltage = '---'.obs;
  final current = '---'.obs;
  final power = '---'.obs;
  final energy = '---'.obs;
  final dailyConsumption = '---'.obs;
  final isLoading = true.obs;
  final activePower = 0.0.obs;
  final connectionStatus = 'checking'.obs;

  final averageConsumption = '---'.obs;
  final expectedMonthlyBill = '---'.obs;

  DateTime? lastUpdateTime;
  DateTime appStartTime = DateTime.now();
  Timer? _connectionCheckTimer;
  Timer? _initialConnectionTimer;

  final String deviceId = GetStorage().read('device_id') ?? '';

  @override
  void onInit() {
    super.onInit();
    if (deviceId.isEmpty) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        Get.offAllNamed(Pages.login.value);
      });
      return;
    }
    listenToReadings();
    startInitialConnectionCheck();
    startConnectionCheck();
    fetchSevenDayStats();
  }

  @override
  void onClose() {
    _connectionCheckTimer?.cancel();
    _initialConnectionTimer?.cancel();
    super.onClose();
  }

  void startInitialConnectionCheck() {
    _initialConnectionTimer = Timer(const Duration(seconds: 10), () {
      if (lastUpdateTime == null) {
        connectionStatus.value = 'disconnected';
      }
    });
  }

  void startConnectionCheck() {
    _connectionCheckTimer =
        Timer.periodic(const Duration(seconds: 2), (timer) {
      if (lastUpdateTime != null) {
        final timeSinceLastUpdate =
            DateTime.now().difference(lastUpdateTime!);
        if (timeSinceLastUpdate.inSeconds >= 13) {
          connectionStatus.value = 'disconnected';
        }
      }
    });
  }

  void listenToReadings() {
    _db.child('readings/$deviceId/latest').onValue.listen((event) {
      if (event.snapshot.exists && event.snapshot.value != null) {
        final data =
            Map<String, dynamic>.from(event.snapshot.value as Map);

        final now = DateTime.now();
        final timeSinceAppStart = now.difference(appStartTime);

        if (timeSinceAppStart.inSeconds > 3) {
          lastUpdateTime = now;
          connectionStatus.value = 'connected';
          _initialConnectionTimer?.cancel();
        }

        power.value =
            '${(data['activePower'] ?? 0).toStringAsFixed(0)} W';
        activePower.value = (data['activePower'] ?? 0).toDouble();
        energy.value =
            '${(data['activeEnergy'] ?? 0).toStringAsFixed(3)} kWh';
        voltage.value =
            '${(data['voltage'] ?? 0).toStringAsFixed(0)} V';
        current.value =
            '${(data['current'] ?? 0).toStringAsFixed(1)} A';
        isLoading.value = false;

        _calculateDailyConsumption(data['activeEnergy'] ?? 0);
      }
    });
  }

  Future<void> _calculateDailyConsumption(
      dynamic currentActiveEnergy) async {
    try {
      final currentEnergy = currentActiveEnergy as num;
      double cumulativeReading = 0;

      final yesterday =
          DateTime.now().subtract(const Duration(days: 1));
      final dateStr =
          '${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}';

      final snapshot = await _db
          .child('snapshots/$deviceId/$dateStr/cumulativeReading')
          .get();

      if (snapshot.exists && snapshot.value != null) {
        cumulativeReading = (snapshot.value as num).toDouble();
      }

      final difference = currentEnergy - cumulativeReading;
      dailyConsumption.value =
          '${difference.toStringAsFixed(3)} ك.و.س';
    } catch (e) {
      dailyConsumption.value = '---';
    }
  }

  Future<void> fetchSevenDayStats() async {
    try {
      final today = DateTime.now();
      double total = 0;
      int validDays = 0;

      for (int i = 1; i <= 7; i++) {
        final day = today.subtract(Duration(days: i));
        final dateStr =
            '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';

        final snapshot = await _db
            .child('snapshots/$deviceId/$dateStr/dailyConsumption')
            .get();

        if (snapshot.exists && snapshot.value != null) {
          final value = (snapshot.value as num).toDouble();
          if (value > 0) {
            total += value;
            validDays++;
          }
        }
      }

      if (validDays < 7) {
        averageConsumption.value = 'لا توجد بيانات كافية بعد';
        expectedMonthlyBill.value = 'لا توجد بيانات كافية بعد';
        return;
      }

      final avg = total / 7;
      averageConsumption.value =
          '${avg.toStringAsFixed(2)} ك.و.س / يوم';

      final price = GetStorage().read<double>('price_per_kwh');
      if (price == null) {
        expectedMonthlyBill.value = 'حدد السعر في الإعدادات';
        return;
      }

      final expectedBill = avg * 30 * price;
      expectedMonthlyBill.value =
          '${_formatWithCommas(expectedBill.toStringAsFixed(0))} ل.س';
    } catch (_) {
      averageConsumption.value = '---';
      expectedMonthlyBill.value = '---';
    }
  }

  String _formatWithCommas(String number) {
    final buffer = StringBuffer();
    final reversed = number.split('').reversed.toList();
    for (int i = 0; i < reversed.length; i++) {
      if (i > 0 && i % 3 == 0) buffer.write(',');
      buffer.write(reversed[i]);
    }
    return buffer.toString().split('').reversed.join();
  }
}
