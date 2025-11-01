import 'dart:ui' show PlatformDispatcher;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final themeNotifierProvider =
NotifierProvider<ThemeNotifier, ThemeMode>(ThemeNotifier.new);

class ThemeNotifier extends Notifier<ThemeMode> {
  static const _prefsKey = 'theme_mode'; // 0=light,1=dark,2=system

  @override
  ThemeMode build() {
    _loadPersisted();
    return ThemeMode.system;
  }

  Future<void> _loadPersisted() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getInt(_prefsKey);
    if (stored != null) state = _fromInt(stored);
  }

  Future<void> _persist(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKey, _toInt(mode));
  }

  bool get _isCurrentlyDark => switch (state) {
    ThemeMode.dark => true,
    ThemeMode.light => false,
    ThemeMode.system =>
    PlatformDispatcher.instance.platformBrightness == Brightness.dark,
  };

  /// Сразу переключает светлая ↔ тёмная (без промежуточного system)
  Future<void> toggle() async {
    final next = _isCurrentlyDark ? ThemeMode.light : ThemeMode.dark;
    state = next;
    await _persist(next);
  }

  Future<void> setDark() async {
    state = ThemeMode.dark;
    await _persist(state);
  }

  Future<void> setLight() async {
    state = ThemeMode.light;
    await _persist(state);
  }

  Future<void> setSystem() async {
    state = ThemeMode.system;
    await _persist(state);
  }

  int _toInt(ThemeMode mode) => switch (mode) {
    ThemeMode.light => 0,
    ThemeMode.dark => 1,
    ThemeMode.system => 2,
  };

  ThemeMode _fromInt(int value) => switch (value) {
    0 => ThemeMode.light,
    1 => ThemeMode.dark,
    _ => ThemeMode.system,
  };
}
