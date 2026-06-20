import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  final SharedPreferences _prefs;

  AppPreferences(this._prefs);

  static const _keyTheme     = 'pref_dark_mode';
  static const _keySorting   = 'pref_sorting';
  static const _keyLastType  = 'pref_last_type';

  bool get isDarkMode => _prefs.getBool(_keyTheme) ?? true;

  Future<void> setDarkMode(bool value) =>
      _prefs.setBool(_keyTheme, value);

  String get favoriteSorting => _prefs.getString(_keySorting) ?? 'byId';

  Future<void> setFavoriteSorting(String value) =>
      _prefs.setString(_keySorting, value);

  String? get lastSelectedType => _prefs.getString(_keyLastType);

  Future<void> setLastSelectedType(String? value) async {
    if (value == null) {
      await _prefs.remove(_keyLastType);
    } else {
      await _prefs.setString(_keyLastType, value);
    }
  }
}
