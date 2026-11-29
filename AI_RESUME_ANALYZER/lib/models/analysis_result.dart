List<String> _list(dynamic v) =>
    (v as List? ?? const []).map((e) => e.toString()).toList();

class AnalysisResult {
  final String id, fileName, role, name, email, phone, summary;
  final DateTime date;
  final int score;
  final Map<String, int> breakdown;
  final List<String> detectedSkills,
      matchedSkills,
      missingSkills,
      education,
      experience,
      projects,
      strengths,
      suggestions;
  final bool aiGenerated;

  const AnalysisResult({
    required this.id,
    required this.fileName,
    required this.role,
    required this.date,
    required this.score,
    required this.breakdown,
    required this.name,
    required this.email,
    required this.phone,
    required this.detectedSkills,
    required this.matchedSkills,
    required this.missingSkills,
    required this.education,
    required this.experience,
    required this.projects,
    this.summary = '',
    this.strengths = const [],
    this.suggestions = const [],
    this.aiGenerated = false,
  });

  /// Maximum points per scoring category (totals 100).
  static const Map<String, int> maxScores = {
    'Skills Match': 50,
    'Education': 15,
    'Experience': 15,
    'Projects': 10,
    'Completeness': 10,
  };

  String get dateLabel {
    const m = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final h = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final min = date.minute.toString().padLeft(2, '0');
    return '${date.day} ${m[date.month - 1]} ${date.year}, $h:$min ${date.hour >= 12 ? 'PM' : 'AM'}';
  }

  AnalysisResult copyWith({
    String? summary,
    List<String>? strengths,
    List<String>? suggestions,
    bool? aiGenerated,
  }) =>
      AnalysisResult(
        id: id, fileName: fileName, role: role, date: date, score: score,
        breakdown: breakdown, name: name, email: email, phone: phone,
        detectedSkills: detectedSkills, matchedSkills: matchedSkills,
        missingSkills: missingSkills, education: education,
        experience: experience, projects: projects,
        summary: summary ?? this.summary,
        strengths: strengths ?? this.strengths,
        suggestions: suggestions ?? this.suggestions,
        aiGenerated: aiGenerated ?? this.aiGenerated,
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'fileName': fileName, 'role': role,
        'date': date.toIso8601String(), 'score': score,
        'breakdown': breakdown, 'name': name, 'email': email, 'phone': phone,
        'detectedSkills': detectedSkills, 'matchedSkills': matchedSkills,
        'missingSkills': missingSkills, 'education': education,
        'experience': experience, 'projects': projects, 'summary': summary,
        'strengths': strengths, 'suggestions': suggestions,
        'aiGenerated': aiGenerated,
      };

  factory AnalysisResult.fromJson(Map<String, dynamic> j) => AnalysisResult(
        id: j['id'], fileName: j['fileName'], role: j['role'],
        date: DateTime.parse(j['date']), score: j['score'],
        breakdown: Map<String, int>.from(j['breakdown'] ?? {}),
        name: j['name'] ?? '', email: j['email'] ?? '', phone: j['phone'] ?? '',
        detectedSkills: _list(j['detectedSkills']),
        matchedSkills: _list(j['matchedSkills']),
        missingSkills: _list(j['missingSkills']),
        education: _list(j['education']),
        experience: _list(j['experience']),
        projects: _list(j['projects']),
        summary: j['summary'] ?? '',
        strengths: _list(j['strengths']),
        suggestions: _list(j['suggestions']),
        aiGenerated: j['aiGenerated'] ?? false,
      );
}
