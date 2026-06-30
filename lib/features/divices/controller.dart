// lib/controllers/devices_controller.dart
import 'package:get/get.dart';

class DeviceItem {
  final String name;
  final double amps;
  const DeviceItem(this.name, this.amps);
}

class DevicesController extends GetxController {
  static const double voltage = 220;

  final amps = '5'.obs;
  final hours = '2'.obs;

  final devices = const <DeviceItem>[
    DeviceItem('البراد', 1.5),
    DeviceItem('المكيف', 6.5),
    DeviceItem('الغسالة', 9),
    DeviceItem('السخان الكهربائي', 8),
    DeviceItem('الفرن الكهربائي', 10),
    DeviceItem('التلفاز', 0.5),
    DeviceItem('المكواة', 5),
    DeviceItem('الميكروويف', 5.5),
    DeviceItem('المكنسة الكهربائية', 6),
    DeviceItem('الإضاءة (المنزل كاملاً)', 1.2),
  ];

  double get _a => double.tryParse(amps.value) ?? 0;
  double get _h => double.tryParse(hours.value) ?? 0;

  double get energyKwh => (_a * voltage * _h) / 1000;

  void pickDevice(DeviceItem d) => amps.value = d.amps.toString();
}
