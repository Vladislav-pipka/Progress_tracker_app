import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:progress_tracker_app/providers/localization_provider.dart';
import 'package:progress_tracker_app/providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = ref.watch(l10nProvider);
    final currentTheme = ref.watch(appThemeModeProvider);
    final currentLocale = ref.watch(appLocaleProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tr('settings')),
      ),
      body: ListView(
        children: [
          _SettingsHeader(l10n.tr('display')),
          SwitchListTile(
            title: Text(l10n.tr('darkMode')),
            value: currentTheme == ThemeMode.dark,
            onChanged: (isDark) {
              ref.read(appThemeModeProvider.notifier).set(isDark ? ThemeMode.dark : ThemeMode.light);
            },
          ),
          ListTile(
            title: Text(l10n.tr('theme')),
            trailing: DropdownButton<ThemeMode>(
              value: currentTheme,
              items: [
                DropdownMenuItem(value: ThemeMode.system, child: Text(l10n.tr('system'))),
                DropdownMenuItem(value: ThemeMode.light, child: Text(l10n.tr('light'))),
                DropdownMenuItem(value: ThemeMode.dark, child: Text(l10n.tr('dark'))),
              ],
              onChanged: (theme) {
                if (theme != null) {
                  ref.read(appThemeModeProvider.notifier).set(theme);
                }
              },
            ),
          ),
          const Divider(),
          _SettingsHeader(l10n.tr('language')),
          ListTile(
            title: Text(l10n.tr('language')),
            trailing: DropdownButton<Locale?>(
              value: currentLocale,
              items: [
                DropdownMenuItem(value: null, child: Text(l10n.tr('system'))),
                const DropdownMenuItem(value: Locale('en'), child: Text('English')),
                const DropdownMenuItem(value: Locale('ru'), child: Text('Русский')),
              ],
              onChanged: (locale) {
                ref.read(appLocaleProvider.notifier).set(locale);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsHeader extends StatelessWidget {
  final String title;
  const _SettingsHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 8.0),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}
