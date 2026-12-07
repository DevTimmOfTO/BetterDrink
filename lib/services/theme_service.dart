import 'package:shared_preferences/shared_preferences.dart';

import '../models/theme_preferences.dart';

/// Persists [ThemePreferences] to on-device storage via shared_preferences.
class ThemeService {
  ThemeService._();
  static final ThemeService instance = ThemeService._();

  static const _keyUseDynamicColor = 'theme_use_dynamic_color';
  static const _keyFontFamily = 'theme_font_family';
  static const _keyStyle = 'theme_style';
  static const _keyThemeMode = 'theme_mode';

  Future<ThemePreferences> load() async {
    final prefs = await SharedPreferences.getInstance();
    return ThemePreferences(
      style: AppStyle.fromName(prefs.getString(_keyStyle)),
      useDynamicColor: prefs.getBool(_keyUseDynamicColor) ??
          ThemePreferences.defaults.useDynamicColor,
      fontFamily: prefs.getString(_keyFontFamily),
      themeMode:
          ThemePreferences.themeModeFromName(prefs.getString(_keyThemeMode)),
    );
  }

  Future<void> save(ThemePreferences preferences) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyStyle, preferences.style.name);
    await prefs.setString(_keyThemeMode, preferences.themeMode.name);
    await prefs.setBool(_keyUseDynamicColor, preferences.useDynamicColor);
    final fontFamily = preferences.fontFamily;
    if (fontFamily == null) {
      await prefs.remove(_keyFontFamily);
    } else {
      await prefs.setString(_keyFontFamily, fontFamily);
    }
  }
}
