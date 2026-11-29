import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/analysis_result.dart';

class StorageService {
  static const _historyKey = 'analysis_history';
  static const _apiKey = 'gemini_api_key';

  static Future<List<AnalysisResult>> loadHistory() async {
    final p = await SharedPreferences.getInstance();
    final out = <AnalysisResult>[];
    for (final s in p.getStringList(_historyKey) ?? <String>[]) {
      try {
        out.add(AnalysisResult.fromJson(jsonDecode(s)));
      } catch (_) {}
    }
    return out;
  }

  static Future<void> saveHistory(List<AnalysisResult> items) async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList(_historyKey, items.map((e) => jsonEncode(e.toJson())).toList());
  }

  static Future<String> loadApiKey() async =>
      (await SharedPreferences.getInstance()).getString(_apiKey) ?? '';

  static Future<void> saveApiKey(String key) async =>
      (await SharedPreferences.getInstance()).setString(_apiKey, key);
}
