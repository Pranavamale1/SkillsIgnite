import 'package:shared_preferences/shared_preferences.dart';

/// Helper class to save, load, and clear user email locally using SharedPreferences
class SharedPrefHelper {
  static const String keyUserEmail = 'user_email';

  /// Save user email in local storage
  static Future<void> saveUserEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyUserEmail, email);
  }

  /// Load user email from local storage
  /// Returns email as String or null if not found
  static Future<String?> loadUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUserEmail);
  }

  /// Clear stored user email from local storage
  static Future<void> clearUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyUserEmail);
  }
}
