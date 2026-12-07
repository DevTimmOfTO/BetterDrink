import 'package:betterdrink/models/theme_preferences.dart';
import 'package:betterdrink/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppStyle.fromName', () {
    test('parses every persisted style name', () {
      for (final style in AppStyle.values) {
        expect(AppStyle.fromName(style.name), style);
      }
    });

    test('falls back to material for missing or unknown values', () {
      expect(AppStyle.fromName(null), AppStyle.material);
      expect(AppStyle.fromName('neon'), AppStyle.material);
    });
  });

  group('ThemePreferences.themeModeFromName', () {
    test('parses every persisted theme mode name', () {
      for (final mode in ThemeMode.values) {
        expect(ThemePreferences.themeModeFromName(mode.name), mode);
      }
    });

    test('falls back to system for missing or unknown values', () {
      expect(ThemePreferences.themeModeFromName(null), ThemeMode.system);
      expect(ThemePreferences.themeModeFromName('dim'), ThemeMode.system);
      expect(ThemePreferences.defaults.themeMode, ThemeMode.system);
    });
  });

  group('AppTheme.build', () {
    test('builds every style in both brightnesses with style tokens', () {
      for (final style in AppStyle.values) {
        for (final brightness in Brightness.values) {
          final theme = AppTheme.build(style, brightness);
          expect(theme.colorScheme.brightness, brightness,
              reason: '$style $brightness');
          expect(theme.extension<AppStyleTokens>(), isNotNull,
              reason: '$style $brightness');
        }
      }
    });

    test('only the material style follows the dynamic color scheme', () {
      final dynamicScheme = ColorScheme.fromSeed(
        seedColor: Colors.purple,
        brightness: Brightness.light,
      );
      for (final style in AppStyle.values) {
        final theme = AppTheme.build(style, Brightness.light,
            dynamicScheme: dynamicScheme);
        expect(
          theme.colorScheme.primary == dynamicScheme.primary,
          style == AppStyle.material,
          reason: '$style',
        );
      }
    });

    test('cupertino uses iOS platform conventions', () {
      final theme = AppTheme.build(AppStyle.cupertino, Brightness.light);
      expect(theme.platform, TargetPlatform.iOS);
      expect(theme.extension<AppStyleTokens>()!.navBarHairline, isTrue);
    });

    test('glass deck has an accent stripe and Sora headlines', () {
      final theme = AppTheme.build(AppStyle.glassDeck, Brightness.light);
      expect(theme.extension<AppStyleTokens>()!.accentStripe, hasLength(4));
      expect(theme.textTheme.headlineMedium?.fontFamily, 'Sora');
      expect(theme.textTheme.bodyMedium?.fontFamily, isNot('Sora'));
    });

    test("glass deck keeps the user's font choice for headlines", () {
      final theme = AppTheme.build(AppStyle.glassDeck, Brightness.light,
          fontFamily: 'serif');
      expect(theme.textTheme.headlineMedium?.fontFamily, 'serif');
    });
  });

  // Switching style animates between the two ThemeData (AnimatedTheme), which
  // throws if any text style can't be lerped — e.g. a partial TextStyle in
  // one style's button theme against a full one in another.
  testWidgets('switching between every pair of styles animates cleanly',
      (tester) async {
    Widget app(AppStyle style, Brightness brightness) => MaterialApp(
          theme: AppTheme.build(style, brightness),
          home: Scaffold(
            body: Column(
              children: [
                FilledButton(onPressed: () {}, child: const Text('Save')),
                const TextField(),
                SwitchListTile.adaptive(
                  value: true,
                  onChanged: (_) {},
                  title: const Text('Switch'),
                ),
              ],
            ),
            bottomNavigationBar: NavigationBar(
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home), label: 'A'),
                NavigationDestination(icon: Icon(Icons.settings), label: 'B'),
              ],
            ),
          ),
        );

    for (final brightness in Brightness.values) {
      for (final from in AppStyle.values) {
        for (final to in AppStyle.values) {
          if (from == to) continue;
          await tester.pumpWidget(app(from, brightness));
          await tester.pumpAndSettle();
          await tester.pumpWidget(app(to, brightness));
          await tester.pump(const Duration(milliseconds: 50));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull,
              reason: '$from -> $to ($brightness)');
        }
      }
    }
  });

  test('copyWith can clear the font family', () {
    const prefs = ThemePreferences(
      style: AppStyle.glassDeck,
      useDynamicColor: false,
      fontFamily: 'serif',
    );
    final cleared = prefs.copyWith(fontFamily: () => null);
    expect(cleared.fontFamily, isNull);
    expect(cleared.style, AppStyle.glassDeck);
    expect(prefs.copyWith(style: AppStyle.cupertino).fontFamily, 'serif');
  });
}
