import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SharedService {
  static late final SharedPreferences pref;
  static const String themeIsDarkKey = "themeIsDark";

  static Future<void> init() async {
    pref = await SharedPreferences.getInstance();
  }

  static Future<void> deleteDir(String key) async {
    await pref.remove(key);
  }

  static Map<String, dynamic>? getMap(String key) {
    String? data = pref.getString(key);
    if (data != null) {
      return Map<String, dynamic>.from(jsonDecode(data));
    }
    return null;
  }

  static Future<void> setMap(Map<String, dynamic> data, String key) async {
    String str = jsonEncode(data);
    await pref.setString(key, str);
  }

  static Future<void> setListMap(
    String key,
    List<Map<String, dynamic>> data,
  ) async {
    List<String> str = data.map((e) => jsonEncode(e)).toList();
    await pref.setStringList(key, str);
  }

  static List<Map<String, dynamic>> getListMap(String key) {
    List<String> data = pref.getStringList(key) ?? [];
    return data.map((e) => Map<String, dynamic>.from(jsonDecode(e))).toList();
  }
}
