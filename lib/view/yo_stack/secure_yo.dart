import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/services/app_preferences.dart';
import '../../core/services/secure_yo_storage.dart';
import '../../l10n/app_localizations.dart';

class SecureYoView extends StatefulWidget {
  final AppPreferences? prefs;
  final SecureYoStorage? storage;
  final LocalAuthentication? localAuth;

  const SecureYoView({
    super.key,
    this.prefs,
    this.storage,
    this.localAuth,
  });

  @override
  State<SecureYoView> createState() => _SecureYoViewState();
}

class _SecureYoViewState extends State<SecureYoView> {
  late final SecureYoStorage _storage;
  late final LocalAuthentication _auth;
  List<SecureYoItem> _yoStack = [];
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = true;
  bool _isAuthenticated = false;
  String _currentTimerOption = 'off';

  @override
  void initState() {
    super.initState();
    _storage = widget.storage ?? SecureYoStorage();
    _auth = widget.localAuth ?? LocalAuthentication();

    _checkAuthAndLoad();
  }

  Future<void> _checkAuthAndLoad() async {
    final requireBio = widget.prefs?.requireBiometricsForSecureYo ?? true;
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
      await _loadData();
    }
  }

  Future<bool> _authenticate() async {
    try {
      final canAuthBiometrics = await _auth.canCheckBiometrics;
      final isSupported = await _auth.isDeviceSupported();
      if (!canAuthBiometrics && !isSupported) return true;

      return await _auth.authenticate(
        localizedReason: 'Please authenticate to access Secure Yo',
      );
    } catch (_) {
      return false;
    }
  }

  Future<void> _loadData() async {
    final timer = await _storage.getAutoDeleteTimer();
    final items = await _storage.loadStack();
    if (mounted) {
      setState(() {
        _currentTimerOption = timer;
        _yoStack = items;
        _isLoading = false;
      });
    }
  }

  Future<void> _saveData() async {
    await _storage.saveStack(_yoStack);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _pushYo() {
    final text = _controller.text.trim();
    final defaultWord = widget.prefs?.quickYoDefaultWord ?? 'Yo';
    final newItem = SecureYoItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      text: text.isNotEmpty ? text : defaultWord,
      createdAt: DateTime.now(),
    );

    setState(() {
      _yoStack.add(newItem);
      _controller.clear();
    });
    _saveData();
  }

  void _popYo() {
    if (_yoStack.isEmpty) return;

    if (_yoStack.last.isPinned) {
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
      _yoStack.removeLast();
    });
    _saveData();
  }

  void _moveToTop(int index) {
    setState(() {
      final item = _yoStack.removeAt(index);
      _yoStack.add(item);
    });
    _saveData();
  }

  void _togglePin(int index) {
    setState(() {
      _yoStack[index].isPinned = !_yoStack[index].isPinned;
    });
    _saveData();
  }

  Future<void> _changeTimerOption(String option) async {
    await _storage.setAutoDeleteTimer(option);
    setState(() {
      _currentTimerOption = option;
    });
    await _loadData();
  }

  String _getStackText() {
    return _yoStack.reversed.map((item) => item.text).join('\n');
  }

  void _shareStack() {
    if (_yoStack.isEmpty) return;
    SharePlus.instance.share(ShareParams(text: _getStackText()));
  }

  void _copyStack(AppLocalizations l10n) {
    if (_yoStack.isEmpty) return;
    Clipboard.setData(ClipboardData(text: _getStackText()));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.stackCopied),
        behavior: SnackBarBehavior.floating,
      ),
    );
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
    final colorScheme = Theme.of(context).colorScheme;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.secureYoStack),
          backgroundColor: colorScheme.primaryContainer,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (!_isAuthenticated) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.secureYoStack),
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
                  await _checkAuthAndLoad();
                },
                icon: const Icon(Icons.lock_open),
                label: const Text('Unlock with Biometrics'),
              ),
            ],
          ),
        ),
      );
    }

    final isTimerEditable = _yoStack.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock, size: 20),
            const SizedBox(width: 8),
            Text(l10n.secureYoStack),
          ],
        ),
        backgroundColor: colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            onPressed: _yoStack.isEmpty ? null : () => _copyStack(l10n),
            tooltip: l10n.copyStack,
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _yoStack.isEmpty ? null : _shareStack,
            tooltip: l10n.shareStack,
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            l10n.stackDepth(_yoStack.length),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const Divider(),
          Expanded(
            child: _yoStack.isEmpty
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
                    itemCount: _yoStack.length,
                    itemBuilder: (context, index) {
                      final reversedIndex = _yoStack.length - 1 - index;
                      final item = _yoStack[reversedIndex];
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
                  controller: _controller,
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
                const SizedBox(height: 12),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.timer_outlined, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          l10n.autoDeleteTimer,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        DropdownButton<String>(
                          value: _currentTimerOption,
                          underline: const SizedBox(),
                          items: ['off', '1d', '1w', '1m', '1y'].map((opt) {
                            return DropdownMenuItem(
                              value: opt,
                              child: Text(_getTimerLabel(l10n, opt)),
                            );
                          }).toList(),
                          onChanged: isTimerEditable
                              ? (val) {
                                  if (val != null) _changeTimerOption(val);
                                }
                              : null,
                        ),
                      ],
                    ),
                    if (!isTimerEditable)
                      Padding(
                        padding: const EdgeInsets.only(top: 2.0),
                        child: Text(
                          l10n.timerOnlyEditableWhenEmpty,
                          style: TextStyle(
                            fontSize: 11,
                            color: colorScheme.outline,
                          ),
                          textAlign: TextAlign.center,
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
