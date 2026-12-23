import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CaveYoItem {
  final String text;
  bool isPinned;

  CaveYoItem({required this.text, this.isPinned = false});

  Map<String, dynamic> toJson() => {
        'text': text,
        'isPinned': isPinned,
      };

  factory CaveYoItem.fromJson(Map<String, dynamic> json) => CaveYoItem(
        text: json['text'] as String,
        isPinned: json['isPinned'] as bool? ?? false,
      );
}

class CaveYoStackModel {
  final String id;
  String name;
  List<CaveYoItem> items;

  CaveYoStackModel({
    required this.id,
    required this.name,
    required this.items,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'items': items.map((e) => e.toJson()).toList(),
      };

  factory CaveYoStackModel.fromJson(Map<String, dynamic> json) => CaveYoStackModel(
        id: json['id'] as String,
        name: json['name'] as String,
        items: (json['items'] as List<dynamic>?)
                ?.map((e) => CaveYoItem.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      );
}

class CaveYoStorage {
  static const String _keyCaveStacks = 'cave_yo_stacks';

  final SharedPreferences _prefs;

  CaveYoStorage(this._prefs);

  static Future<CaveYoStorage> init() async {
    final prefs = await SharedPreferences.getInstance();
    return CaveYoStorage(prefs);
  }

  List<CaveYoStackModel> loadStacks() {
    final jsonStr = _prefs.getString(_keyCaveStacks);
    if (jsonStr == null || jsonStr.isEmpty) {
      return [
        CaveYoStackModel(id: '1', name: 'Work', items: []),
        CaveYoStackModel(id: '2', name: 'Personal', items: []),
        CaveYoStackModel(id: '3', name: 'Ideas', items: []),
      ];
    }
    try {
      final List<dynamic> jsonList = json.decode(jsonStr) as List<dynamic>;
      return jsonList
          .map((e) => CaveYoStackModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [
        CaveYoStackModel(id: '1', name: 'Work', items: []),
        CaveYoStackModel(id: '2', name: 'Personal', items: []),
        CaveYoStackModel(id: '3', name: 'Ideas', items: []),
      ];
    }
  }

  Future<bool> saveStacks(List<CaveYoStackModel> stacks) async {
    final jsonStr = json.encode(stacks.map((e) => e.toJson()).toList());
    return await _prefs.setString(_keyCaveStacks, jsonStr);
  }
}
