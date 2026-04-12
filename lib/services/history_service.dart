import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryItem {
  final String date;
  final String cipherName;
  final String mode; // Encrypt or Decrypt
  final String input;
  final String output;
  final String key;

  HistoryItem({
    required this.date,
    required this.cipherName,
    required this.mode,
    required this.input,
    required this.output,
    required this.key,
  });

  Map<String, dynamic> toJson() => {
        'date': date,
        'cipherName': cipherName,
        'mode': mode,
        'input': input,
        'output': output,
        'key': key,
      };

  factory HistoryItem.fromJson(Map<String, dynamic> json) => HistoryItem(
        date: json['date'],
        cipherName: json['cipherName'],
        mode: json['mode'],
        input: json['input'],
        output: json['output'],
        key: json['key'],
      );
}

class HistoryService {
  static const String _historyKey = 'cipher_history';

  Future<void> saveHistory(HistoryItem item) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList(_historyKey) ?? [];
    
    // Add new item to the beginning
    historyJson.insert(0, jsonEncode(item.toJson()));
    
    // Keep only last 50 items
    if (historyJson.length > 50) {
      historyJson = historyJson.sublist(0, 50);
    }
    
    await prefs.setStringList(_historyKey, historyJson);
  }

  Future<List<HistoryItem>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyJson = prefs.getStringList(_historyKey) ?? [];
    
    return historyJson.map((jsonStr) {
      return HistoryItem.fromJson(jsonDecode(jsonStr));
    }).toList();
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }
}
