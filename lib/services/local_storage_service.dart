import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String isLoginKey = "isLogin";

  Future<void> saveLoginStatus(bool value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(isLoginKey, value);
  }

  Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool(isLoginKey) ?? false;
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();
  }
}
