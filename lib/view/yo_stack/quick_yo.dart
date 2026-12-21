import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/services/app_preferences.dart';
import '../../l10n/app_localizations.dart';

class YoItem {
  final String text;
  bool isPinned;

  YoItem({required this.text, this.isPinned = false});
}

class QuickYoView extends StatefulWidget {
  final AppPreferences? prefs;

  const QuickYoView({super.key, this.prefs});

  @override
  State<QuickYoView> createState() => _QuickYoViewState();
}

class _QuickYoViewState extends State<QuickYoView> {
  final List<YoItem> _yoStack = [];
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _pushYo() {
    setState(() {
      final text = _controller.text.trim();
      final defaultWord = widget.prefs?.quickYoDefaultWord ?? 'Yo';
      _yoStack.add(YoItem(text: text.isNotEmpty ? text : defaultWord));
      _controller.clear();
    });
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
  }

  void _moveToTop(int index) {
    setState(() {
      final item = _yoStack.removeAt(index);
      _yoStack.add(item);
    });
  }

  void _togglePin(int index) {
    setState(() {
      _yoStack[index].isPinned = !_yoStack[index].isPinned;
    });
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

  Future<bool?> _showExitConfirmationDialog() {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard Stack?'),
        content: const Text('If you leave now, your current stack will be lost.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Discard'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return PopScope(
      canPop: _yoStack.isEmpty,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _showExitConfirmationDialog();
        if (shouldPop == true && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.quickYoStack),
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
