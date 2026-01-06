

import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  /// Save user token
  static Future<void> saveUserToken(String token) async {
    final SharedPreferences prefs = await _prefs;
    await prefs.setString('access_token', token);
  }

  /// Get user token
  static Future<String?> getUserToken() async {
    final SharedPreferences prefs = await _prefs;
    return prefs.getString('access_token');
  }

  /// Remove user token (for logout)
  static Future<void> removeUserToken() async {
    final SharedPreferences prefs = await _prefs;
    await prefs.remove('access_token');
  }
}
