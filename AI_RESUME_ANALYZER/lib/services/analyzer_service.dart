import 'dart:math';
import '../core/job_roles.dart';
import '../models/analysis_result.dart';
import 'resume_parser.dart';

/// Rule-based analysis: parsing, skill matching, scoring (out of 100).
class AnalyzerService {
  static final _degree = RegExp(
      r'\b(bachelor|master|phd|bsc|msc|bscs|bse|bs|ms|mba|degree|university|college|intermediate|fsc)\b',
      caseSensitive: false);

  static AnalysisResult analyze({
    required String text,
    required String fileName,
    required String role,
  }) {
    final p = ResumeParser.parse(text);
    final required = jobRoles[role] ?? const <String>[];
    final matched = required.where((s) => ResumeParser.hasSkill(p.lower, s)).toList();
    final missing = required.where((s) => !matched.contains(s)).toList();

    final skillsPts = required.isEmpty ? 0 : (matched.length / required.length * 50).round();
    final eduPts = p.education.isEmpty ? 0 : (_degree.hasMatch(p.education.join(' ')) ? 15 : 8);
    final expPts = p.experience.isEmpty ? 0 : min(15, 5 + p.experience.length);
    final projPts = p.projects.isEmpty ? 0 : min(10, 4 + p.projects.length);
    final compPts = (p.email.isNotEmpty ? 3 : 0) +
        (p.phone.isNotEmpty ? 3 : 0) +
        (p.name.isNotEmpty ? 2 : 0) +
        (p.wordCount >= 150 ? 2 : 0);

    final breakdown = {
      'Skills Match': skillsPts,
      'Education': eduPts,
      'Experience': expPts,
      'Projects': projPts,
      'Completeness': compPts,
    };
    final total = breakdown.values.fold<int>(0, (a, b) => a + b).clamp(0, 100);

    final result = AnalysisResult(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      fileName: fileName, role: role, date: DateTime.now(), score: total,
      breakdown: breakdown, name: p.name, email: p.email, phone: p.phone,
      detectedSkills: p.skills,
      matchedSkills: matched.map(ResumeParser.prettySkill).toList(),
      missingSkills: missing.map(ResumeParser.prettySkill).toList(),
      education: p.education, experience: p.experience, projects: p.projects,
    );
    return result.copyWith(
      summary: 'Your resume matches ${matched.length} of ${required.length} '
          'key skills for $role and scores $total/100.',
      suggestions: localSuggestions(result, p.wordCount),
    );
  }

  static List<String> localSuggestions(AnalysisResult r, [int words = 200]) {
    final s = <String>[];
    for (final m in r.missingSkills.take(4)) {
      s.add('Add "$m" to your skills, and show it in a project or job if you have used it.');
    }
    if (r.projects.isEmpty) s.add('Add a Projects section with 2-3 projects, the tools used, and the result of each.');
    if (r.experience.isEmpty) s.add('Add an Experience or Internship section, even for part-time or volunteer work.');
    if (r.education.isEmpty) s.add('Add an Education section with degree, university and graduation year.');
    if (r.email.isEmpty || r.phone.isEmpty) s.add('Put your email and phone number at the top of the resume.');
    if (words < 150) s.add('Your resume is short. Add more detail about what you built and achieved.');
    s.add('Use numbers where possible, e.g. "Reduced load time by 30%".');
    return s;
  }
}
