import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/analysis_result.dart';

class GeminiService {
  GeminiService(this.apiKey);
  final String apiKey;
  static const _model = 'gemini-2.5-flash';

  /// Adds an AI summary, strengths and improvement suggestions to [r].
  Future<AnalysisResult> enrich(AnalysisResult r, String resumeText) async {
    final text = resumeText.length > 8000 ? resumeText.substring(0, 8000) : resumeText;
    final prompt = '''
You are an expert resume reviewer. The candidate is applying for: ${r.role}.
Automated score: ${r.score}/100.
Matched skills: ${r.matchedSkills.join(', ')}.
Missing skills: ${r.missingSkills.join(', ')}.

Resume text:
"""
$text
"""

Reply ONLY with JSON in this exact shape:
{"summary": "2-3 sentence overall assessment",
 "strengths": ["3 to 4 short strengths"],
 "suggestions": ["5 to 7 specific, actionable improvements for this role"]}''';

    final uri = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$apiKey');
    final res = await http
        .post(uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'contents': [
                {'parts': [{'text': prompt}]}
              ],
              'generationConfig': {'responseMimeType': 'application/json', 'temperature': 0.4},
            }))
        .timeout(const Duration(seconds: 60));

    if (res.statusCode != 200) {
      String msg = 'HTTP ${res.statusCode}';
      try {
        msg = jsonDecode(res.body)['error']['message'] ?? msg;
      } catch (_) {}
      throw Exception(msg);
    }

    final body = jsonDecode(res.body);
    var out = body['candidates'][0]['content']['parts'][0]['text'] as String;
    out = out.replaceAll(RegExp(r'```json|```'), '').trim();
    final j = jsonDecode(out) as Map<String, dynamic>;
    List<String> l(dynamic v) => (v as List? ?? []).map((e) => e.toString()).toList();

    return r.copyWith(
      summary: (j['summary'] ?? r.summary).toString(),
      strengths: l(j['strengths']),
      suggestions: l(j['suggestions']).isEmpty ? r.suggestions : l(j['suggestions']),
      aiGenerated: true,
    );
  }
}
