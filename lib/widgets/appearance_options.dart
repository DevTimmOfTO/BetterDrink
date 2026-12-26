import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/theme_preferences.dart';
import '../providers/theme_provider.dart';

/// Appearance options (theme, app style, device accent color, font), used in
/// Settings › Appearance and in onboarding's Look step. Applies
/// immediately on change rather than being gated behind the Save button,
/// matching how a live theme preview is normally expected to behave.
class AppearanceOptions extends ConsumerWidget {
  const AppearanceOptions({super.key, this.showStylePicker = true});

  /// Off in onboarding, which shows the styles as previews instead.
  final bool showStylePicker;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final theme = ref.watch(themeProvider);
    final notifier = ref.read(themeProvider.notifier);
    final dynamicColorAvailable = theme.style == AppStyle.material;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(loc.themeModeTitle, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: SegmentedButton<ThemeMode>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                icon: const Icon(Icons.brightness_auto_rounded),
                label: Text(loc.themeModeSystem),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: const Icon(Icons.light_mode_rounded),
                label: Text(loc.themeModeLight),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: const Icon(Icons.dark_mode_rounded),
                label: Text(loc.themeModeDark),
              ),
            ],
            selected: {theme.themeMode},
            onSelectionChanged: (selection) =>
                notifier.update(theme.copyWith(themeMode: selection.single)),
          ),
        ),
        if (showStylePicker) ...[
          const SizedBox(height: 20),
          Text(
            loc.appStyleTitle,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<AppStyle>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: AppStyle.material,
                  label: Text(loc.appStyleMaterial),
                ),
                ButtonSegment(
                  value: AppStyle.cupertino,
                  label: Text(loc.appStyleCupertino),
                ),
                ButtonSegment(
                  value: AppStyle.glassDeck,
                  label: Text(loc.appStyleGlassDeck),
                ),
              ],
              selected: {theme.style},
              onSelectionChanged: (selection) =>
                  notifier.update(theme.copyWith(style: selection.single)),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            switch (theme.style) {
              AppStyle.material => loc.appStyleMaterialDescription,
              AppStyle.cupertino => loc.appStyleCupertinoDescription,
              AppStyle.glassDeck => loc.appStyleGlassDeckDescription,
            },
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 8),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: Text(loc.useDynamicColorTitle),
          subtitle: Text(
            dynamicColorAvailable
                ? loc.useDynamicColorDescription
                : loc.useDynamicColorUnavailable,
          ),
          value: dynamicColorAvailable && theme.useDynamicColor,
          onChanged: dynamicColorAvailable
              ? (value) =>
                    notifier.update(theme.copyWith(useDynamicColor: value))
              : null,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String?>(
          initialValue: theme.fontFamily,
          decoration: InputDecoration(labelText: loc.fontFamilyTitle),
          items: [
            DropdownMenuItem(value: null, child: Text(loc.fontFamilyDefault)),
            DropdownMenuItem(value: 'serif', child: Text(loc.fontFamilySerif)),
            DropdownMenuItem(
              value: 'sans-serif-condensed',
              child: Text(loc.fontFamilyCondensed),
            ),
            DropdownMenuItem(
              value: 'monospace',
              child: Text(loc.fontFamilyMonospace),
            ),
          ],
          onChanged: (value) =>
              notifier.update(theme.copyWith(fontFamily: () => value)),
        ),
      ],
    );
  }
}
