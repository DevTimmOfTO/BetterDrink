/// The overall look of the app, independent of light/dark mode.
enum AppStyle {
  /// Material 3 with large rounded corners: the app's original look. The only
  /// style that can follow the device's dynamic (Material You) accent color.
  material,

  /// Flat, iOS-inspired look: grouped grey background, white cards, smaller
  /// corners, system blue accent, iOS page transitions and switches.
  cupertino,

  /// Warm "boutique hardware" look: cream deck background, tinted cards with
  /// soft drop shadows, a four-color accent stripe and Sora headlines.
  glassDeck;

  /// Parses a persisted [name], falling back to [AppStyle.material] for
  /// missing or unknown values (e.g. written by a newer app version).
  static AppStyle fromName(String? name) => AppStyle.values.firstWhere(
    (style) => style.name == name,
    orElse: () => AppStyle.material,
  );
}

/// User-configurable appearance options, persisted via [ThemeService].
class ThemePreferences {
  const ThemePreferences({
    required this.style,
    required this.useDynamicColor,
    required this.fontFamily,
  });

  static const ThemePreferences defaults = ThemePreferences(
    style: AppStyle.material,
    useDynamicColor: true,
    fontFamily: null,
  );

  final AppStyle style;

  /// Whether to theme the app from the device's wallpaper-derived accent
  /// color (Material You, Android 12+) instead of the app's own seed color.
  /// Only honored by [AppStyle.material]; the other styles have a fixed
  /// palette that is part of their identity.
  final bool useDynamicColor;

  /// An Android system font family name (e.g. 'serif'), or null to use the
  /// style's default font.
  final String? fontFamily;

  ThemePreferences copyWith({
    AppStyle? style,
    bool? useDynamicColor,
    String? Function()? fontFamily,
  }) => ThemePreferences(
    style: style ?? this.style,
    useDynamicColor: useDynamicColor ?? this.useDynamicColor,
    fontFamily: fontFamily != null ? fontFamily() : this.fontFamily,
  );
}
