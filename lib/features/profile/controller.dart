// lib/controllers/settings_controller.dart
import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
enum LimitType { kwh, syp }

class SettingsController extends GetxController {
  // التعرفة بالليرة السورية لكل ك.و.س
  final tariffSypPerKwh = 800.0.obs;

  void setTariff(double value) => tariffSypPerKwh.value = value;
  final type = LimitType.kwh.obs;
  final value = 300.0.obs;
  final enabled = true.obs;

  static const _kLimit = 'sg-limit';

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_kLimit);
    if (raw != null) {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      type.value = (m['type'] == 'syp') ? LimitType.syp : LimitType.kwh;
      value.value = (m['value'] as num).toDouble();
      enabled.value = m['enabled'] == true;
    }
  }

  Future<void> save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_kLimit, jsonEncode({
      'type': type.value == LimitType.syp ? 'syp' : 'kwh',
      'value': value.value,
      'enabled': enabled.value,
    }));
  }

  void setType(LimitType t, double tariff) {
    type.value = t;
    value.value = t == LimitType.kwh ? 300 : 300 * tariff;
    save();
  }

  void setValue(double v) {
    value.value = v.clamp(1, double.infinity).roundToDouble();
    save();
  }

  void toggleEnabled() {
    enabled.value = !enabled.value;
    save();
  }
}

