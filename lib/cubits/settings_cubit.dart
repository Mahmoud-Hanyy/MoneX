import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class SettingsState {
  final ThemeMode themeMode;
  final Locale locale;
  final double budgetLimit;

  SettingsState({
    required this.themeMode,
    required this.locale,
    required this.budgetLimit,
  });

  SettingsState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    double? budgetLimit,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      budgetLimit: budgetLimit ?? this.budgetLimit,
    );
  }
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit()
      : super(SettingsState(
          themeMode: ThemeMode.system,
          locale: const Locale('en'),
          budgetLimit: 0.0,
        ));

  Box? _settingsBox;

  Future<void> loadSettings() async {
    _settingsBox = await Hive.openBox('settings');
    
    final isDark = _settingsBox!.get('isDark', defaultValue: false);
    final languageCode = _settingsBox!.get('languageCode', defaultValue: 'en');
    final budgetLimit = _settingsBox!.get('budgetLimit', defaultValue: 0.0);

    emit(SettingsState(
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      locale: Locale(languageCode),
      budgetLimit: budgetLimit,
    ));
  }

  Future<void> toggleTheme(bool isDark) async {
    if (_settingsBox == null) return;
    await _settingsBox!.put('isDark', isDark);
    emit(state.copyWith(themeMode: isDark ? ThemeMode.dark : ThemeMode.light));
  }

  Future<void> setLocale(Locale locale) async {
    if (_settingsBox == null) return;
    await _settingsBox!.put('languageCode', locale.languageCode);
    emit(state.copyWith(locale: locale));
  }

  Future<void> setBudgetLimit(double limit) async {
    if (_settingsBox == null) return;
    await _settingsBox!.put('budgetLimit', limit);
    emit(state.copyWith(budgetLimit: limit));
  }
}
