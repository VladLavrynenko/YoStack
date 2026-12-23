import 'package:flutter/material.dart';
import '../../core/services/app_preferences.dart';
import '../../core/services/secure_yo_storage.dart';
import '../../l10n/app_localizations.dart';

class SettingsView extends StatefulWidget {
  final AppPreferences prefs;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final SecureYoStorage? secureYoStorage;

  const SettingsView({
    super.key,
    required this.prefs,
    required this.onThemeModeChanged,
    this.secureYoStorage,
  });

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  late ThemeMode _selectedThemeMode;
  late TextEditingController _defaultWordController;
  late bool _requireBiometricsSecure;
  late bool _requireBiometricsCave;
  late final SecureYoStorage _secureStorage;
  String _secureYoTimer = 'off';

  @override
  void initState() {
    super.initState();
    _selectedThemeMode = widget.prefs.themeMode;
    _requireBiometricsSecure = widget.prefs.requireBiometricsForSecureYo;
    _requireBiometricsCave = widget.prefs.requireBiometricsForCaveYo;
    _defaultWordController = TextEditingController(
      text: widget.prefs.quickYoDefaultWord,
    );
    _secureStorage = widget.secureYoStorage ?? SecureYoStorage();
    _loadSecureTimer();
  }

  Future<void> _loadSecureTimer() async {
    final timer = await _secureStorage.getAutoDeleteTimer();
    if (mounted) {
      setState(() {
        _secureYoTimer = timer;
      });
    }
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

  Future<void> _updateSecureTimer(String option) async {
    await _secureStorage.setAutoDeleteTimer(option);
    setState(() {
      _secureYoTimer = option;
    });
  }

  void _toggleBiometricsSecure(bool value) {
    setState(() {
      _requireBiometricsSecure = value;
    });
    widget.prefs.setRequireBiometricsForSecureYo(value);
  }

  void _toggleBiometricsCave(bool value) {
    setState(() {
      _requireBiometricsCave = value;
    });
    widget.prefs.setRequireBiometricsForCaveYo(value);
  }

  String _getTimerLabel(AppLocalizations l10n, String option) {
    switch (option) {
      case '1d':
        return l10n.timer1Day;
      case '1w':
        return l10n.timer1Week;
      case '1m':
        return l10n.timer1Month;
      case '1y':
        return l10n.timer1Year;
      case 'off':
      default:
        return l10n.timerOff;
    }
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
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Security & Biometrics',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  title: Text(l10n.biometricsSettingTitle),
                  secondary: const Icon(Icons.fingerprint),
                  value: _requireBiometricsSecure,
                  onChanged: _toggleBiometricsSecure,
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(),
                SwitchListTile(
                  title: Text(l10n.biometricsCaveSettingTitle),
                  secondary: const Icon(Icons.fingerprint),
                  value: _requireBiometricsCave,
                  onChanged: _toggleBiometricsCave,
                  contentPadding: EdgeInsets.zero,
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
                  l10n.secureYoSettings,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.timer_outlined),
                    const SizedBox(width: 8),
                    Text(
                      l10n.autoDeleteTimer,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const Spacer(),
                    DropdownButton<String>(
                      value: _secureYoTimer,
                      underline: const SizedBox(),
                      items: ['off', '1d', '1w', '1m', '1y'].map((opt) {
                        return DropdownMenuItem(
                          value: opt,
                          child: Text(_getTimerLabel(l10n, opt)),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) _updateSecureTimer(val);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
