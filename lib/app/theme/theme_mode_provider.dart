import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Owns the app-wide [ThemeMode] (light / dark / system). Single state-management
/// approach is Riverpod (guard 05). Defaults to following the OS.
///
/// Persistence (remembering the choice across launches via `shared_preferences`)
/// is added when light prefs land; for now this is in-memory session state.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.system;

  void setMode(ThemeMode mode) => state = mode;
}

final NotifierProvider<ThemeModeNotifier, ThemeMode> themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);
