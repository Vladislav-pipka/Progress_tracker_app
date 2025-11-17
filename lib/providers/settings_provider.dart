import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_provider.g.dart';

@riverpod
class AppThemeMode extends _$AppThemeMode {
  @override
  ThemeMode build() {
    // Here you could read from SharedPreferences to persist the theme
    return ThemeMode.system;
  }

  void set(ThemeMode themeMode) {
    state = themeMode;
    // Here you would save to SharedPreferences
  }
}

@riverpod
class AppLocale extends _$AppLocale {
  @override
  Locale? build() {
    // Here you could read from SharedPreferences to persist the locale
    return null; // System default
  }

  void set(Locale? locale) {
    state = locale;
    // Here you would save to SharedPreferences
  }
}
