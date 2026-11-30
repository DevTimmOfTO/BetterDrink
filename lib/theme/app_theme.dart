import 'package:flutter/material.dart';

import '../models/theme_preferences.dart';

/// Water-themed seed color driving the whole Material 3 palette when the
/// device's dynamic (Material You) color scheme isn't used.
const Color _seed = Color(0xFF2BB6C4);

/// Per-style values widgets need beyond what [ThemeData] carries. Read with
/// [AppStyleTokens.of].
@immutable
class AppStyleTokens extends ThemeExtension<AppStyleTokens> {
  const AppStyleTokens({
    required this.cornerRadius,
    this.accentStripe,
    this.navBarHairline = false,
  });

  /// Corner radius for large rounded surfaces (cards, banners, quick-add
  /// grids), matching the card shape of the active style.
  final double cornerRadius;

  /// Colors of the thin gradient stripe drawn above the bottom navigation
  /// bar, or null for no stripe.
  final List<Color>? accentStripe;

  /// Whether to draw an iOS-style hairline separator above the bottom
  /// navigation bar.
  final bool navBarHairline;

  static const AppStyleTokens _fallback = AppStyleTokens(cornerRadius: 28);

  static AppStyleTokens of(BuildContext context) =>
      Theme.of(context).extension<AppStyleTokens>() ?? _fallback;

  @override
  AppStyleTokens copyWith({
    double? cornerRadius,
    List<Color>? accentStripe,
    bool? navBarHairline,
  }) => AppStyleTokens(
    cornerRadius: cornerRadius ?? this.cornerRadius,
    accentStripe: accentStripe ?? this.accentStripe,
    navBarHairline: navBarHairline ?? this.navBarHairline,
  );

  @override
  AppStyleTokens lerp(AppStyleTokens? other, double t) {
    if (other == null) return this;
    return AppStyleTokens(
      cornerRadius: cornerRadius + (other.cornerRadius - cornerRadius) * t,
      accentStripe: t < 0.5 ? accentStripe : other.accentStripe,
      navBarHairline: t < 0.5 ? navBarHairline : other.navBarHairline,
    );
  }
}

/// Builds the app's [ThemeData] for each [AppStyle] in light and dark mode.
class AppTheme {
  AppTheme._();

  static ThemeData light({
    AppStyle style = AppStyle.material,
    ColorScheme? dynamicScheme,
    String? fontFamily,
  }) => build(
    style,
    Brightness.light,
    dynamicScheme: dynamicScheme,
    fontFamily: fontFamily,
  );

  static ThemeData dark({
    AppStyle style = AppStyle.material,
    ColorScheme? dynamicScheme,
    String? fontFamily,
  }) => build(
    style,
    Brightness.dark,
    dynamicScheme: dynamicScheme,
    fontFamily: fontFamily,
  );

  /// [dynamicScheme] is only used by [AppStyle.material]; the other styles
  /// have a fixed palette.
  static ThemeData build(
    AppStyle style,
    Brightness brightness, {
    ColorScheme? dynamicScheme,
    String? fontFamily,
  }) => switch (style) {
    AppStyle.material => _material(brightness, dynamicScheme, fontFamily),
    AppStyle.cupertino => _cupertino(brightness, fontFamily),
    AppStyle.glassDeck => _glassDeck(brightness, fontFamily),
  };

  // ---------------------------------------------------------------------------
  // Material: the original look.
  // ---------------------------------------------------------------------------

  static ThemeData _material(
    Brightness brightness,
    ColorScheme? dynamicScheme,
    String? fontFamily,
  ) {
    const radius = 28.0;
    final colorScheme =
        dynamicScheme ??
        ColorScheme.fromSeed(seedColor: _seed, brightness: brightness);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: colorScheme.surface,
      extensions: const [AppStyleTokens(cornerRadius: radius)],
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
      inputDecorationTheme: _inputTheme(
        colorScheme,
        fill: colorScheme.surfaceContainerHigh,
        radius: 18,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        elevation: 0,
        height: 72,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Cupertino: flat, iOS-inspired.
  // ---------------------------------------------------------------------------

  static ThemeData _cupertino(Brightness brightness, String? fontFamily) {
    const radius = 12.0;
    final isDark = brightness == Brightness.dark;
    final colorScheme = isDark ? _cupertinoDark : _cupertinoLight;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
      // iOS page transitions, bouncing scroll physics, and adaptive widgets
      // (e.g. SwitchListTile.adaptive) rendering their Cupertino variant.
      platform: TargetPlatform.iOS,
      splashFactory: NoSplash.splashFactory,
      scaffoldBackgroundColor: colorScheme.surface,
      extensions: const [
        AppStyleTokens(cornerRadius: radius, navBarHairline: true),
      ],
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          // No custom textStyle: a partial (inherit: true) TextStyle here
          // can't be lerped against the other styles' full button text
          // styles, which throws while animating between app styles.
        ),
      ),
      inputDecorationTheme: _inputTheme(
        colorScheme,
        fill: isDark ? const Color(0xFF2C2C2E) : const Color(0xFFEFEFF4),
        radius: 10,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainer,
        elevation: 0,
        height: 64,
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          ),
        ),
        // Built from the full typography style (inherit: false) so it lerps
        // cleanly against the other styles' nav labels.
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => Typography.material2021(platform: TargetPlatform.iOS)
              .englishLike
              .labelSmall!
              .copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                fontFamily: fontFamily,
                color: states.contains(WidgetState.selected)
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      // Selected segment in the accent blue rather than Material's default
      // secondaryContainer (systemGreen tint), which reads as "success".
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? colorScheme.primaryContainer
                : null,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? colorScheme.primary
                : colorScheme.onSurface,
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outline,
        thickness: 0.5,
        space: 0.5,
      ),
    );
  }

  /// iOS system colors (systemBlue, systemGreen, systemOrange, grouped
  /// background, secondary label, separator).
  static const _cupertinoLight = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF007AFF),
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFE5F0FF),
    onPrimaryContainer: Color(0xFF003A7A),
    secondary: Color(0xFF34C759),
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFE3F7E8),
    onSecondaryContainer: Color(0xFF0B4A1E),
    tertiary: Color(0xFFFF9500),
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFFFF0DB),
    onTertiaryContainer: Color(0xFF663C00),
    error: Color(0xFFFF3B30),
    onError: Colors.white,
    errorContainer: Color(0xFFFFE5E3),
    onErrorContainer: Color(0xFF7A0E08),
    surface: Color(0xFFF2F2F7),
    onSurface: Colors.black,
    onSurfaceVariant: Color(0xFF6C6C70),
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Colors.white,
    surfaceContainer: Color(0xFFF9F9F9),
    surfaceContainerHigh: Colors.white,
    surfaceContainerHighest: Color(0xFFE5E5EA),
    outline: Color(0xFFC6C6C8),
    outlineVariant: Color(0xFFE5E5EA),
    inverseSurface: Color(0xFF1C1C1E),
    onInverseSurface: Colors.white,
    inversePrimary: Color(0xFF0A84FF),
    surfaceTint: Colors.transparent,
  );

  static const _cupertinoDark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF0A84FF),
    onPrimary: Colors.white,
    primaryContainer: Color(0xFF0A2E55),
    onPrimaryContainer: Color(0xFFCFE4FF),
    secondary: Color(0xFF30D158),
    onSecondary: Color(0xFF00210A),
    secondaryContainer: Color(0xFF0F3D1C),
    onSecondaryContainer: Color(0xFFC8F5D3),
    tertiary: Color(0xFFFF9F0A),
    onTertiary: Color(0xFF2B1700),
    tertiaryContainer: Color(0xFF4A2E00),
    onTertiaryContainer: Color(0xFFFFE0B2),
    error: Color(0xFFFF453A),
    onError: Colors.white,
    errorContainer: Color(0xFF5C1410),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Colors.black,
    onSurface: Colors.white,
    onSurfaceVariant: Color(0xFF98989F),
    surfaceContainerLowest: Colors.black,
    surfaceContainerLow: Color(0xFF1C1C1E),
    surfaceContainer: Color(0xFF161618),
    surfaceContainerHigh: Color(0xFF1C1C1E),
    surfaceContainerHighest: Color(0xFF2C2C2E),
    outline: Color(0xFF38383A),
    outlineVariant: Color(0xFF2C2C2E),
    inverseSurface: Color(0xFFF2F2F7),
    onInverseSurface: Colors.black,
    inversePrimary: Color(0xFF007AFF),
    surfaceTint: Colors.transparent,
  );

  // ---------------------------------------------------------------------------
  // Glass Deck: warm boutique-hardware look (timmofto.dev design system).
  // ---------------------------------------------------------------------------

  static const _teal = Color(0xFF2F9C95);
  static const _coral = Color(0xFFE8927C);
  static const _brass = Color(0xFFC9A227);
  static const _sapphire = Color(0xFF4C6FE7);

  static ThemeData _glassDeck(Brightness brightness, String? fontFamily) {
    const radius = 22.0;
    final isDark = brightness == Brightness.dark;
    final colorScheme = isDark ? _glassDeckDark : _glassDeckLight;
    // Hairline border every deck surface carries (CSS: 1px rgba(ink, 0.1)).
    final edge = isDark ? const Color(0x1AFFFFFF) : const Color(0x1A2B2620);
    final shadow = isDark ? Colors.black : const Color(0xFF2B2620);

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: colorScheme.surface,
      extensions: const [
        AppStyleTokens(
          cornerRadius: radius,
          accentStripe: [_teal, _brass, _coral, _sapphire],
        ),
      ],
      cardTheme: CardThemeData(
        elevation: 4,
        shadowColor: shadow.withValues(alpha: isDark ? 0.5 : 0.35),
        surfaceTintColor: Colors.transparent,
        color: colorScheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: edge),
        ),
        margin: EdgeInsets.zero,
      ),
      // Tactile, bevelled button: raised with a hard shadow, sinks on press.
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Color(0x26000000)),
            ),
          ),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
          elevation: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.pressed) ||
                    states.contains(WidgetState.disabled)
                ? 0
                : 3,
          ),
          shadowColor: WidgetStatePropertyAll(shadow.withValues(alpha: 0.6)),
        ),
      ),
      inputDecorationTheme: _inputTheme(
        colorScheme,
        fill: colorScheme.surface,
        radius: 14,
        border: BorderSide(color: edge),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        elevation: 0,
        height: 72,
        indicatorColor: colorScheme.primaryContainer,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        // Default selected icon color is onSecondaryContainer, which would
        // clash with the teal (primaryContainer) indicator.
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? Colors.white : null,
        ),
      ),
    );

    // Sora for headlines, unless the user picked a font of their own.
    if (fontFamily != null) return base;
    TextStyle? sora(TextStyle? style, FontWeight weight) =>
        style?.copyWith(fontFamily: 'Sora', fontWeight: weight);
    final text = base.textTheme;
    return base.copyWith(
      textTheme: text.copyWith(
        displayLarge: sora(text.displayLarge, FontWeight.w700),
        displayMedium: sora(text.displayMedium, FontWeight.w700),
        displaySmall: sora(text.displaySmall, FontWeight.w700),
        headlineLarge: sora(text.headlineLarge, FontWeight.w700),
        headlineMedium: sora(text.headlineMedium, FontWeight.w600),
        headlineSmall: sora(text.headlineSmall, FontWeight.w600),
        titleLarge: sora(text.titleLarge, FontWeight.w600),
      ),
    );
  }

  static const _glassDeckLight = ColorScheme(
    brightness: Brightness.light,
    primary: _teal,
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFD1E7E1),
    onPrimaryContainer: Color(0xFF16524D),
    secondary: _coral,
    onSecondary: Color(0xFF3A1A10),
    secondaryContainer: Color(0xFFFBE9E0),
    onSecondaryContainer: Color(0xFF6B2E1E),
    tertiary: _brass,
    onTertiary: Color(0xFF3A2E05),
    tertiaryContainer: Color(0xFFF4EACD),
    onTertiaryContainer: Color(0xFF5A4708),
    error: Color(0xFFC2453D),
    onError: Colors.white,
    errorContainer: Color(0xFFFCE1DE),
    onErrorContainer: Color(0xFF6E1A14),
    surface: Color(0xFFF4EFE6), // --deck
    onSurface: Color(0xFF2B2620), // --ink
    // --ink-soft (#8A8175) darkened slightly to reach 4.5:1 on the deck.
    onSurfaceVariant: Color(0xFF6F665A),
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Color(0xFFFFFCF6), // --deck-hi
    surfaceContainer: Color(0xFFEFE8DC),
    surfaceContainerHigh: Color(0xFFFFFCF6),
    surfaceContainerHighest: Color(0xFFE8E0D2),
    outline: Color(0xFFD5CFC5),
    outlineVariant: Color(0xFFE3DCD0),
    inverseSurface: Color(0xFF2B2620),
    onInverseSurface: Color(0xFFF4EFE6),
    inversePrimary: Color(0xFF5EC4BC),
    surfaceTint: Colors.transparent,
  );

  static const _glassDeckDark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF5EC4BC),
    onPrimary: Color(0xFF0E2A28),
    primaryContainer: Color(0xFF1F4744),
    onPrimaryContainer: Color(0xFFBFEDE8),
    secondary: Color(0xFFF0A893),
    onSecondary: Color(0xFF4A2014),
    secondaryContainer: Color(0xFF5A3328),
    onSecondaryContainer: Color(0xFFFFDBD0),
    tertiary: Color(0xFFE0BE4F),
    onTertiary: Color(0xFF3A2E05),
    tertiaryContainer: Color(0xFF4D3F12),
    onTertiaryContainer: Color(0xFFF6E3A6),
    error: Color(0xFFFF8A80),
    onError: Color(0xFF4A0E0A),
    errorContainer: Color(0xFF6E1A14),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF26221D), // --deck
    onSurface: Color(0xFFF3ECE2), // --ink
    onSurfaceVariant: Color(0xFFB8AC9A), // --ink-soft
    surfaceContainerLowest: Color(0xFF1E1A16),
    surfaceContainerLow: Color(0xFF2A251F),
    surfaceContainer: Color(0xFF2E2822), // --panel
    surfaceContainerHigh: Color(0xFF332D26), // --deck-hi
    surfaceContainerHighest: Color(0xFF3B342C),
    outline: Color(0xFF5A5146),
    outlineVariant: Color(0xFF443C33),
    inverseSurface: Color(0xFFF3ECE2),
    onInverseSurface: Color(0xFF26221D),
    inversePrimary: _teal,
    surfaceTint: Colors.transparent,
  );

  // ---------------------------------------------------------------------------

  static InputDecorationTheme _inputTheme(
    ColorScheme colorScheme, {
    required Color fill,
    required double radius,
    BorderSide border = BorderSide.none,
  }) {
    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(color: colorScheme.error, width: 2),
    );
    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: border,
    );
    return InputDecorationTheme(
      filled: true,
      fillColor: fill,
      // The base border may be invisible (fields are distinguished by their
      // fill color, not an outline) -- but that would carry over to the
      // error state too unless given an explicit, visible border here.
      errorBorder: errorBorder,
      focusedErrorBorder: errorBorder,
      border: baseBorder,
      // Outlined styles (Glass Deck) keep their hairline when enabled and
      // highlight it on focus; borderless styles stay borderless throughout.
      enabledBorder: border == BorderSide.none ? null : baseBorder,
      focusedBorder: border == BorderSide.none
          ? null
          : OutlineInputBorder(
              borderRadius: BorderRadius.circular(radius),
              borderSide: BorderSide(color: colorScheme.primary, width: 2),
            ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    );
  }
}
