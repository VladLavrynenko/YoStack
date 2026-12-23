import 'package:flutter/material.dart';
import '../../core/services/app_preferences.dart';
import '../../l10n/app_localizations.dart';
import '../yo_stack/cave_yo.dart';
import '../yo_stack/quick_yo.dart';
import '../yo_stack/secure_yo.dart';

class HomeView extends StatelessWidget {
  final AppPreferences prefs;

  const HomeView({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.quickControls,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildControlCard(
                  context,
                  title: l10n.quickYo,
                  icon: Icons.add,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuickYoView(prefs: prefs),
                      ),
                    );
                  },
                ),
                _buildControlCard(
                  context,
                  title: l10n.secureYo,
                  icon: Icons.lock_outline,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SecureYoView(prefs: prefs),
                      ),
                    );
                  },
                ),
                _buildControlCard(
                  context,
                  title: l10n.caveYo,
                  icon: Icons.folder_special_outlined,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CaveYoView(prefs: prefs),
                      ),
                    );
                  },
                ),
                _buildDisabledCard(
                  context,
                  title: l10n.inDevelopment,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Quick Access to different Yos
  Widget _buildControlCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDisabledCard(BuildContext context, {required String title}) {
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerHighest.withAlpha(128),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade400),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.construction, size: 40, color: Colors.grey.shade500),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
