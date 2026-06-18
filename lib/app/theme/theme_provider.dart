import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../features/tasks/data/task_local_storage.dart';
import 'app_theme_mode.dart';

final appThemeModeProvider =
    StateNotifierProvider<AppThemeModeNotifier, AppThemeMode>((ref) {
      return AppThemeModeNotifier();
    });

final materialThemeModeProvider = Provider<ThemeMode>((ref) {
  final mode = ref.watch(appThemeModeProvider);

  switch (mode) {
    case AppThemeMode.light:
      return ThemeMode.light;
    case AppThemeMode.dark:
      return ThemeMode.dark;
    case AppThemeMode.system:
      return ThemeMode.system;
  }
});

class AppThemeModeNotifier extends StateNotifier<AppThemeMode> {
  AppThemeModeNotifier() : super(_loadInitialTheme());

  static AppThemeMode _loadInitialTheme() {
    final saved = TaskLocalStorage.loadThemeMode();

    switch (saved) {
      case 'light':
        return AppThemeMode.light;
      case 'dark':
        return AppThemeMode.dark;
      case 'system':
      default:
        return AppThemeMode.system;
    }
  }

  Future<void> changeTheme(AppThemeMode mode) async {
    state = mode;
    await TaskLocalStorage.saveThemeMode(mode.name);
  }

  
}
