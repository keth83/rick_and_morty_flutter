import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Глобальный провайдер темы: без autoDispose
final themeNotifierProvider =
NotifierProvider<ThemeNotifier, ThemeMode>(ThemeNotifier.new);

class ThemeNotifier extends Notifier<ThemeMode> {
  static const String _prefsKey = 'theme_mode'; // 0=light,1=dark,2=system

  @override
  ThemeMode build() {
    // Возвращаем system сразу и асинхронно подгружаем сохранённое значение
    _loadPersisted(); // без await — нас слушает MyApp, провайдер не будет уничтожен
    return ThemeMode.system;
  }

  Future<void> _loadPersisted() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getInt(_prefsKey);
      if (stored == null) return;
      final loaded = _fromInt(stored);
      // здесь безопасно просто присвоить
      state = loaded;
    } catch (_) {
      // ignore
    }
  }

  Future<void> _persist(ThemeMode mode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_prefsKey, _toInt(mode));
    } catch (_) {
      // ignore
    }
  }

  Future<void> toggle() async {
    final next = switch (state) {
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
      ThemeMode.system => ThemeMode.light,
    };
    state = next;
    await _persist(next);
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
