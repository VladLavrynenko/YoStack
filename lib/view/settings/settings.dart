import 'package:flutter/material.dart';
import '../../core/services/app_preferences.dart';
import '../../l10n/app_localizations.dart';

class SettingsView extends StatefulWidget {
  final AppPreferences prefs;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const SettingsView({
    super.key,
    required this.prefs,
    required this.onThemeModeChanged,
  });

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  late ThemeMode _selectedThemeMode;
  late TextEditingController _defaultWordController;

  @override
  void initState() {
    super.initState();
    _selectedThemeMode = widget.prefs.themeMode;
    _defaultWordController = TextEditingController(
      text: widget.prefs.quickYoDefaultWord,
    );
  }

  @override
  void dispose() {
    _defaultWordController.dispose();
    super.dispose();
  }

  void _updateThemeMode(ThemeMode mode) {
    setState(() {
      _selectedThemeMode = mode;
    });
    widget.prefs.setThemeMode(mode);
    widget.onThemeModeChanged(mode);
  }

  void _saveDefaultWord(String value) {
    final word = value.trim().isEmpty ? 'Yo' : value.trim();
    widget.prefs.setQuickYoDefaultWord(word);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Default word saved!'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text(
          l10n.settings,
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 24),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Appearance',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                SegmentedButton<ThemeMode>(
                  segments: const [
                    ButtonSegment<ThemeMode>(
                      value: ThemeMode.system,
                      label: Text('System'),
                      icon: Icon(Icons.brightness_auto),
                    ),
                    ButtonSegment<ThemeMode>(
                      value: ThemeMode.light,
                      label: Text('Light'),
                      icon: Icon(Icons.light_mode),
                    ),
                    ButtonSegment<ThemeMode>(
                      value: ThemeMode.dark,
                      label: Text('Dark'),
                      icon: Icon(Icons.dark_mode),
                    ),
                  ],
                  selected: {_selectedThemeMode},
                  onSelectionChanged: (Set<ThemeMode> selection) {
                    _updateThemeMode(selection.first);
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Yo Defaults',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _defaultWordController,
                  decoration: InputDecoration(
                    labelText: 'Default Yo Word',
                    hintText: 'e.g. Yo',
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.save),
                      onPressed: () => _saveDefaultWord(_defaultWordController.text),
                    ),
                  ),
                  onSubmitted: _saveDefaultWord,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
