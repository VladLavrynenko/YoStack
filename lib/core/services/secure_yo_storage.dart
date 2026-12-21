import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureYoItem {
  final String id;
  final String text;
  bool isPinned;
  final DateTime createdAt;

  SecureYoItem({
    required this.id,
    required this.text,
    this.isPinned = false,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'isPinned': isPinned,
        'createdAt': createdAt.toIso8601String(),
      };

  factory SecureYoItem.fromJson(Map<String, dynamic> json) => SecureYoItem(
        id: json['id'] as String,
        text: json['text'] as String,
        isPinned: json['isPinned'] as bool? ?? false,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

class SecureYoStorage {
  static const String _keyStack = 'secure_yo_stack';
  static const String _keyTimer = 'secure_yo_timer';

  final FlutterSecureStorage _storage;

  SecureYoStorage({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  Future<String> getAutoDeleteTimer() async {
    final timer = await _storage.read(key: _keyTimer);
    return timer ?? 'off';
  }

  Future<void> setAutoDeleteTimer(String option) async {
    await _storage.write(key: _keyTimer, value: option);
  }

  Future<List<SecureYoItem>> loadStack() async {
    final timerOption = await getAutoDeleteTimer();
    final jsonStr = await _storage.read(key: _keyStack);
    if (jsonStr == null || jsonStr.isEmpty) return [];

    try {
      final List<dynamic> jsonList = json.decode(jsonStr) as List<dynamic>;
      final items = jsonList
          .map((e) => SecureYoItem.fromJson(e as Map<String, dynamic>))
          .toList();

      final expiryDuration = getExpiryDuration(timerOption);
      if (expiryDuration != null) {
        final now = DateTime.now();
        final validItems = items.where((item) {
          final expiryDate = item.createdAt.add(expiryDuration);
          return now.isBefore(expiryDate);
        }).toList();

        if (validItems.length != items.length) {
          await saveStack(validItems);
        }
        return validItems;
      }

      return items;
    } catch (_) {
      return [];
    }
  }

  Future<void> saveStack(List<SecureYoItem> items) async {
    final jsonStr = json.encode(items.map((e) => e.toJson()).toList());
    await _storage.write(key: _keyStack, value: jsonStr);
  }

  static Duration? getExpiryDuration(String option) {
    switch (option) {
      case '1d':
        return const Duration(days: 1);
      case '1w':
        return const Duration(days: 7);
      case '1m':
        return const Duration(days: 30);
      case '1y':
        return const Duration(days: 365);
      case 'off':
      default:
        return null;
    }
  }
}
