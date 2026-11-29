import 'package:flutter/foundation.dart';
import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  String apiKey = '';
  Future<void> load() async => apiKey = await StorageService.loadApiKey();
  Future<void> save(String key) async {
    apiKey = key.trim();
    await StorageService.saveApiKey(apiKey);
    notifyListeners();
  }
}
