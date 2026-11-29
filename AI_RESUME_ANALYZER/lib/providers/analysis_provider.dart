import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import '../models/analysis_result.dart';
import '../services/analyzer_service.dart';
import '../services/file_extractor.dart';
import '../services/gemini_service.dart';

enum Status { idle, extracting, analyzing, aiThinking }

class AnalysisProvider extends ChangeNotifier {
  PlatformFile? file;
  String? role;
  Status status = Status.idle;
  String? error;
  String? notice; // non-fatal message (e.g. AI unavailable)

  bool get busy => status != Status.idle;
  bool get canAnalyze => file != null && role != null && !busy;

  String get statusText => switch (status) {
        Status.extracting => 'Reading your resume...',
        Status.analyzing => 'Scoring skills and sections...',
        Status.aiThinking => 'Generating AI suggestions...',
        Status.idle => '',
      };

  Future<void> pickFile() async {
    error = null;
    final r = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
      withData: true,
    );
    if (r == null || r.files.isEmpty) return;
    final f = r.files.first;
    if (f.bytes == null) {
      error = 'Could not read the selected file.';
    } else if (f.size > 5 * 1024 * 1024) {
      error = 'File is too large. Maximum size is 5 MB.';
    } else {
      file = f;
    }
    notifyListeners();
  }

  void setRole(String? v) {
    role = v;
    notifyListeners();
  }

  void removeFile() {
    file = null;
    notifyListeners();
  }

  Future<AnalysisResult?> analyze(String apiKey) async {
    if (!canAnalyze) return null;
    error = null;
    notice = null;
    status = Status.extracting;
    notifyListeners();
    try {
      final text = FileExtractor.extract(file!.name, file!.bytes!);
      if (text.trim().length < 50) {
        throw Exception('No readable text found. Scanned/image-only resumes are not supported.');
      }
      status = Status.analyzing;
      notifyListeners();
      var result = AnalyzerService.analyze(text: text, fileName: file!.name, role: role!);

      if (apiKey.isEmpty) {
        notice = 'Add a Gemini API key in Settings to get AI-powered suggestions.';
      } else {
        status = Status.aiThinking;
        notifyListeners();
        try {
          result = await GeminiService(apiKey).enrich(result, text);
        } catch (e) {
          notice = 'AI unavailable, showing rule-based suggestions. (${e.toString().replaceFirst('Exception: ', '')})';
        }
      }
      return result;
    } catch (e) {
      error = e.toString().replaceFirst('Exception: ', '');
      return null;
    } finally {
      status = Status.idle;
      notifyListeners();
    }
  }
}
