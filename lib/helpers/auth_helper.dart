import 'package:shared_preferences/shared_preferences.dart';

class AuthHelper {
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _usersKeyPrefix = 'user_';

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  static Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, value);
  }

  static Future<bool> register(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_usersKeyPrefix$username';
    if (prefs.containsKey(key)) {
      return false; 
    }
    await prefs.setString(key, password);
    return true;
  }

  static Future<bool> login(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '$_usersKeyPrefix$username';
    final storedPassword = prefs.getString(key);
    if (storedPassword == password) {
      await setLoggedIn(true);
      return true;
    }
    return false;
  }

  static Future<void> logout() async {
    await setLoggedIn(false);
  }
}
