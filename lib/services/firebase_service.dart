import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  
  // جلب بيانات الاستهلاك الحالية
  static Future<Map<String, dynamic>> getCurrentConsumption() async {
    try {
      DocumentSnapshot doc = await _db.collection('consumption').doc('current').get();
      return doc.data() as Map<String, dynamic>;
    } catch (e) {
      print('Error fetching current consumption: $e');
      return _getDefaultData();
    }
  }
  
  // جلب إحصائيات اليوم
  static Future<Map<String, dynamic>> getTodayStats() async {
    try {
      DocumentSnapshot doc = await _db.collection('stats').doc('today').get();
      return doc.data() as Map<String, dynamic>;
    } catch (e) {
      print('Error fetching today stats: $e');
      return _getDefaultStats();
    }
  }
  
  // جلب بيانات الفاتورة
  static Future<Map<String, dynamic>> getBillData() async {
    try {
      DocumentSnapshot doc = await _db.collection('billing').doc('current').get();
      return doc.data() as Map<String, dynamic>;
    } catch (e) {
      print('Error fetching bill data: $e');
      return _getDefaultBillData();
    }
  }
  
  // بيانات افتراضية في حال فشل الاتصال
  static Map<String, dynamic> _getDefaultData() {
    return {
      'currentWatts': 1194,
      'isConnected': true,
      'lastUpdate': DateTime.now().toIso8601String(),
    };
  }
  
  static Map<String, dynamic> _getDefaultStats() {
    return {
      'totalToday': 26.4,
      'minimum': 434,
      'peak': 1904,
      'average7Days': 27.1,
    };
  }
  
  static Map<String, dynamic> _getDefaultBillData() {
    return {
      'estimatedBill': 841,
      'currency': 'ل.س',
      'totalKwh': 8410,
      'ratePerKwh': 10,
    };
  }
}
