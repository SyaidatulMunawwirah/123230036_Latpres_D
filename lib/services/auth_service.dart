import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _usernameKey = 'logged_in_username';

  Future<String?> getSavedUsername() async {
    final preferences = await SharedPreferences.getInstance();
    final username = preferences.getString(_usernameKey)?.trim();
    if (username == null || username.isEmpty) return null;
    return username;
  }

  Future<void> saveUsername(String username) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_usernameKey, username.trim());
  }

  Future<void> logout() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_usernameKey);
  }
}
