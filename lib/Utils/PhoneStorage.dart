import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class PhoneStorage {
  static const String _key = 'saved_phones_map';

  /// حفظ رقم مرتبط بـ serviceId
  static Future<void> savePhone(String phone, String serviceId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    Map<String, List<String>> phoneMap = {};

    if (raw != null) {
      phoneMap = Map<String, dynamic>.from(json.decode(raw))
          .map((k, v) => MapEntry(k, List<String>.from(v)));
    }

    final currentPhones = phoneMap[serviceId] ?? [];

    if (!currentPhones.contains(phone)) {
      currentPhones.add(phone);
      phoneMap[serviceId] = currentPhones;
      await prefs.setString(_key, json.encode(phoneMap));
    }
  }

  /// جلب الأرقام المرتبطة بـ serviceId
  static Future<List<String>> getPhones(String serviceId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];

    final phoneMap = Map<String, dynamic>.from(json.decode(raw));
    final List<String> list = List<String>.from(phoneMap[serviceId] ?? []);
    return list;
  }
}
