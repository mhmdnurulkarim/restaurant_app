import 'package:restaurant_app/data/model/setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  final SharedPreferences _preferences;

  SharedPreferencesService(this._preferences);

  static const String _keyThemeMode = "MY_THEME_MODE";
  static const String _keyNotification = "MY_NOTIFICATION";

  Future<void> saveSettingValue(Setting setting) async {
    try {
      await _preferences.setBool(_keyThemeMode, setting.themeMode);
      await _preferences.setBool(_keyNotification, setting.notificationEnable);
    } catch (e) {
      throw Exception("Shared preferences cannot save the setting value.");
    }
  }

  Setting getSettingValue() {
    return Setting(
      themeMode: _preferences.getBool(_keyThemeMode) ?? false,
      notificationEnable: _preferences.getBool(_keyNotification) ?? false,
    );
  }
}
