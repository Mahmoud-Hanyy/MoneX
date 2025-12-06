import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../cubits/settings_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader(l10n.language),
              Card(
                child: Column(
                  children: [
                    RadioListTile<String>(
                      title: Text(l10n.english),
                      value: 'en',
                      groupValue: state.locale.languageCode,
                      onChanged: (value) {
                        context.read<SettingsCubit>().setLocale(const Locale('en'));
                      },
                    ),
                    RadioListTile<String>(
                      title: Text(l10n.arabic),
                      value: 'ar',
                      groupValue: state.locale.languageCode,
                      onChanged: (value) {
                        context.read<SettingsCubit>().setLocale(const Locale('ar'));
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              _buildSectionHeader(l10n.theme),
              Card(
                child: SwitchListTile(
                  title: Text(state.themeMode == ThemeMode.dark ? l10n.dark : l10n.light),
                  value: state.themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    context.read<SettingsCubit>().toggleTheme(value);
                  },
                ),
              ),
              const SizedBox(height: 24),

              _buildSectionHeader(l10n.budgetLimit),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        '${state.budgetLimit.toStringAsFixed(0)} EGP',
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      Slider(
                        value: state.budgetLimit,
                        min: 0,
                        max: 50000,
                        divisions: 100,
                        label: state.budgetLimit.round().toString(),
                        onChanged: (value) {
                          context.read<SettingsCubit>().setBudgetLimit(value);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4, right: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
