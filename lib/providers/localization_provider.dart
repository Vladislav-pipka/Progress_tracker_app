import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:progress_tracker_app/providers/settings_provider.dart';

// This provider will hold the loaded localization strings for the current language
final localizationProvider = FutureProvider<Map<String, String>>((ref) async {
  final locale = ref.watch(appLocaleProvider);
  final langCode = locale?.languageCode ?? 'en'; // Default to English

  try {
    final jsonString = await rootBundle.loadString('assets/l10n/$langCode.json');
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    return jsonMap.map((key, value) => MapEntry(key, value.toString()));
  } catch (e) {
    // If the file for the selected language is not found, fall back to English
    final jsonString = await rootBundle.loadString('assets/l10n/en.json');
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    return jsonMap.map((key, value) => MapEntry(key, value.toString()));
  }
});

// A helper class to make accessing translations easier and safer
class AppLocalizations {
  final Map<String, String> _strings;

  AppLocalizations(this._strings);

  // The main translation method
  String tr(String key) {
    return _strings[key] ?? key; // Return the key itself if translation is not found
  }
}

// A provider that exposes the helper class
final l10nProvider = Provider<AppLocalizations>((ref) {
  // Watch the future provider and return the AppLocalizations instance
  // when the data is available, or an empty one while loading/on error.
  final asyncValue = ref.watch(localizationProvider);
  return asyncValue.when(
    data: (strings) => AppLocalizations(strings),
    loading: () => AppLocalizations({}), // Provide an empty map while loading
    error: (err, stack) => AppLocalizations({}), // Provide an empty map on error
  );
});
