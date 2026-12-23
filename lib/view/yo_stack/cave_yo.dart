import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/services/app_preferences.dart';
import '../../core/services/cave_yo_storage.dart';
import '../../l10n/app_localizations.dart';

class CaveYoView extends StatefulWidget {
  final AppPreferences? prefs;
  final CaveYoStorage? storage;
  final LocalAuthentication? localAuth;

  const CaveYoView({
    super.key,
    this.prefs,
    this.storage,
    this.localAuth,
  });

  @override
  State<CaveYoView> createState() => _CaveYoViewState();
}

class _CaveYoViewState extends State<CaveYoView> {
  CaveYoStorage? _storage;
  late final LocalAuthentication _auth;
  List<CaveYoStackModel> _stacks = [];
  int _selectedStackIndex = 0;
  final TextEditingController _pushController = TextEditingController();
  final TextEditingController _newStackController = TextEditingController();
  bool _isLoading = true;
  bool _isAuthenticated = false;

  @override
  void initState() {
    super.initState();
    _auth = widget.localAuth ?? LocalAuthentication();
    _checkAuthAndInit();
  }

  Future<void> _checkAuthAndInit() async {
    final requireBio = widget.prefs?.requireBiometricsForCaveYo ?? true;
    if (requireBio) {
      final success = await _authenticate();
      if (!success) {
        if (mounted) {
          setState(() {
            _isAuthenticated = false;
            _isLoading = false;
          });
        }
        return;
      }
    }

    if (mounted) {
      setState(() {
        _isAuthenticated = true;
      });
      await _initStorage();
    }
  }

  Future<bool> _authenticate() async {
    try {
      final canAuthBiometrics = await _auth.canCheckBiometrics;
      final isSupported = await _auth.isDeviceSupported();
      if (!canAuthBiometrics && !isSupported) return true;

      return await _auth.authenticate(
        localizedReason: 'Please authenticate to access Cave Yos',
      );
    } catch (_) {
      return false;
    }
  }

  Future<void> _initStorage() async {
    _storage = widget.storage ?? await CaveYoStorage.init();
    final loaded = _storage!.loadStacks();
    if (mounted) {
      setState(() {
        _stacks = loaded;
        if (_selectedStackIndex >= _stacks.length) {
          _selectedStackIndex = 0;
        }
        _isLoading = false;
      });
    }
  }

  Future<void> _saveStacks() async {
    if (_storage != null) {
      await _storage!.saveStacks(_stacks);
    }
  }

  @override
  void dispose() {
    _pushController.dispose();
    _newStackController.dispose();
    super.dispose();
  }

  CaveYoStackModel? get _currentStack {
    if (_stacks.isEmpty || _selectedStackIndex >= _stacks.length) return null;
    return _stacks[_selectedStackIndex];
  }

  void _pushYo() {
    final stack = _currentStack;
    if (stack == null) return;

    final text = _pushController.text.trim();
    final defaultWord = widget.prefs?.quickYoDefaultWord ?? 'Yo';
    setState(() {
      stack.items.add(
        CaveYoItem(text: text.isNotEmpty ? text : defaultWord),
      );
      _pushController.clear();
    });
    _saveStacks();
  }

  void _popYo() {
    final stack = _currentStack;
    if (stack == null || stack.items.isEmpty) return;

    if (stack.items.last.isPinned) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cannot pop a pinned item!'),
          duration: Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      stack.items.removeLast();
    });
    _saveStacks();
  }

  void _moveToTop(int index) {
    final stack = _currentStack;
    if (stack == null) return;

    setState(() {
      final item = stack.items.removeAt(index);
      stack.items.add(item);
    });
    _saveStacks();
  }

  void _togglePin(int index) {
    final stack = _currentStack;
    if (stack == null) return;

    setState(() {
      stack.items[index].isPinned = !stack.items[index].isPinned;
    });
    _saveStacks();
  }

  void _showAddStackDialog(AppLocalizations l10n) {
    _newStackController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.addStack),
        content: TextField(
          controller: _newStackController,
          decoration: InputDecoration(
            labelText: l10n.stackName,
            border: const OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = _newStackController.text.trim();
              if (name.isNotEmpty) {
                setState(() {
                  _stacks.add(
                    CaveYoStackModel(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: name,
                      items: [],
                    ),
                  );
                  _selectedStackIndex = _stacks.length - 1;
                });
                _saveStacks();
              }
              Navigator.of(context).pop();
            },
            child: Text(l10n.addStack),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteCurrentStack(AppLocalizations l10n) {
    final stack = _currentStack;
    if (stack == null || _stacks.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('At least one stack must remain!'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${l10n.deleteStack}: "${stack.name}"?'),
        content: Text(l10n.confirmDeleteStack),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _stacks.removeAt(_selectedStackIndex);
                if (_selectedStackIndex >= _stacks.length) {
                  _selectedStackIndex = _stacks.length - 1;
                }
              });
              _saveStacks();
              Navigator.of(context).pop();
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(l10n.deleteStack),
          ),
        ],
      ),
    );
  }

  String _getStackText() {
    final stack = _currentStack;
    if (stack == null || stack.items.isEmpty) return '';
    return stack.items.reversed.map((item) => item.text).join('\n');
  }

  void _shareStack() {
    final text = _getStackText();
    if (text.isEmpty) return;
    SharePlus.instance.share(ShareParams(text: text));
  }

  void _copyStack(AppLocalizations l10n) {
    final text = _getStackText();
    if (text.isEmpty) return;
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.stackCopied),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.caveYoStack),
          backgroundColor: colorScheme.primaryContainer,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (!_isAuthenticated) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.caveYoStack),
          backgroundColor: colorScheme.primaryContainer,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.fingerprint, size: 80, color: Colors.blueAccent),
              const SizedBox(height: 16),
              Text(
                l10n.biometricAuthFailed,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () async {
                  setState(() => _isLoading = true);
                  await _checkAuthAndInit();
                },
                icon: const Icon(Icons.lock_open),
                label: const Text('Unlock with Biometrics'),
              ),
            ],
          ),
        ),
      );
    }

    final current = _currentStack;
    final items = current?.items ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.folder_special, size: 20),
            const SizedBox(width: 8),
            Text(current?.name ?? l10n.caveYo),
          ],
        ),
        backgroundColor: colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            onPressed: items.isEmpty ? null : () => _copyStack(l10n),
            tooltip: l10n.copyStack,
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: items.isEmpty ? null : _shareStack,
            tooltip: l10n.shareStack,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _confirmDeleteCurrentStack(l10n),
            tooltip: l10n.deleteStack,
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          // Todoist-style Horizontal Slider for switching stacks
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _stacks.length + 1,
              itemBuilder: (context, index) {
                if (index == _stacks.length) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: ActionChip(
                      avatar: const Icon(Icons.add, size: 18),
                      label: Text(l10n.addStack),
                      onPressed: () => _showAddStackDialog(l10n),
                    ),
                  );
                }

                final isSelected = index == _selectedStackIndex;
                final stackItem = _stacks[index];

                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    selected: isSelected,
                    showCheckmark: false,
                    avatar: Icon(
                      isSelected ? Icons.folder_open : Icons.folder,
                      size: 18,
                      color: isSelected ? colorScheme.onPrimary : colorScheme.primary,
                    ),
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          stackItem.name,
                          style: TextStyle(
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            color: isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? colorScheme.onPrimary.withValues(alpha: 0.2)
                                : colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${stackItem.items.length}',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? colorScheme.onPrimary : colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    selectedColor: colorScheme.primary,
                    backgroundColor: colorScheme.surfaceContainerHigh,
                    onSelected: (_) {
                      setState(() {
                        _selectedStackIndex = index;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.stackDepth(items.length),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const Divider(),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text(
                      l10n.emptyStackHint,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: colorScheme.onSurfaceVariant),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 8,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final reversedIndex = items.length - 1 - index;
                      final item = items[reversedIndex];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: GestureDetector(
                          onLongPress: () => _togglePin(reversedIndex),
                          onDoubleTap: () => _moveToTop(reversedIndex),
                          child: Container(
                            decoration: BoxDecoration(
                              color: item.isPinned
                                  ? colorScheme.primaryContainer.withValues(alpha: 0.3)
                                  : colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: item.isPinned
                                    ? colorScheme.primary
                                    : colorScheme.primary.withAlpha(51),
                                width: item.isPinned ? 2 : 1,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 16,
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              clipBehavior: Clip.none,
                              children: [
                                Text(
                                  item.text,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                if (item.isPinned)
                                  const Positioned(
                                    top: -6,
                                    right: -6,
                                    child: Icon(
                                      Icons.push_pin,
                                      size: 16,
                                      color: Colors.redAccent,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(13),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _pushController,
                  decoration: InputDecoration(
                    labelText: l10n.wordToPush,
                    hintText: l10n.defaultsToYo,
                    border: const OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _pushYo(),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _pushYo,
                        icon: const Icon(Icons.add),
                        label: Text(l10n.pushYo),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _popYo,
                        icon: const Icon(Icons.remove_circle_outline),
                        label: Text(l10n.pop),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
