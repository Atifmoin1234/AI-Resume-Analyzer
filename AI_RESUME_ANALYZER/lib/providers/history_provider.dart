import 'package:flutter/foundation.dart';
import '../models/analysis_result.dart';
import '../services/storage_service.dart';

class HistoryProvider extends ChangeNotifier {
  List<AnalysisResult> items = [];

  Future<void> load() async => items = await StorageService.loadHistory();

  Future<void> add(AnalysisResult r) async {
    items.insert(0, r);
    if (items.length > 50) items = items.sublist(0, 50);
    notifyListeners();
    await StorageService.saveHistory(items);
  }

  Future<void> remove(String id) async {
    items.removeWhere((e) => e.id == id);
    notifyListeners();
    await StorageService.saveHistory(items);
  }

  Future<void> clear() async {
    items = [];
    notifyListeners();
    await StorageService.saveHistory(items);
  }
}
