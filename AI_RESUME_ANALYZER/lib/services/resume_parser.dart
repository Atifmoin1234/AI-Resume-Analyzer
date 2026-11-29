import '../core/job_roles.dart';

class ParsedResume {
  final String name, email, phone, lower;
  final int wordCount;
  final List<String> skills, education, experience, projects;
  ParsedResume({
    required this.name, required this.email, required this.phone,
    required this.lower, required this.wordCount, required this.skills,
    required this.education, required this.experience, required this.projects,
  });
}

class ResumeParser {
 static const _sections = <String, List<String>>{
  'education': [
    'education',
    'academic background',
    'academic qualifications',
    'qualifications',
    'education and training',
  ],

   'experience': [
  'experience',
  'work experience',
  'professional experience',
  'employment history',
  'internships',
  'internship',
  'internship experience',
  'work history',
  'employment',
  'career history',
  'professional background',
  'work background',
  'employment details',
],

  'projects': [
    'projects',
    'academic projects',
    'personal projects',
    'key projects',
    'project experience',
  ],

  'skills': [
    'skills',
    'technical skills',
    'key skills',
    'core competencies',
    'technologies',
    'skills and tools',
  ],

  'other': [
    'summary',
    'profile',
    'objective',
    'career objective',
    'professional summary',
    'about me',
    'certifications',
    'certificates',
    'achievements',
    'awards',
    'languages',
    'interests',
    'hobbies',
    'references',
    'publications',
    'contact',
    'relevant coursework',
    'additional information',
  ],
};

  static const _pretty = {
    'ui/ux': 'UI/UX', 'node.js': 'Node.js', 'next.js': 'Next.js', 'ci/cd': 'CI/CD',
    'power bi': 'Power BI', 'scikit-learn': 'Scikit-learn', 'tensorflow': 'TensorFlow',
    'postgresql': 'PostgreSQL', 'mongodb': 'MongoDB', 'javascript': 'JavaScript',
    'typescript': 'TypeScript', 'github': 'GitHub', 'pytorch': 'PyTorch',
    'mysql': 'MySQL', 'opencv': 'OpenCV', 'git': 'Git', 'json': 'JSON',
    'vue': 'Vue', 'graphql': 'GraphQL', 'c++': 'C++', 'c#': 'C#', 'oop': 'OOP',
    'nlp': 'NLP', 'aws': 'AWS', 'sqlite': 'SQLite',
  };

  static String prettySkill(String s) {
    if (_pretty.containsKey(s)) return _pretty[s]!;
    return s.split(' ').map((w) {
      if (w.length <= 3) return w.toUpperCase();
      return w[0].toUpperCase() + w.substring(1);
    }).join(' ');
  }

  static bool hasSkill(String lower, String skill) => RegExp(
          '(?<![a-z0-9+#])${RegExp.escape(skill)}(?![a-z0-9+#])')
      .hasMatch(lower);

  static String? _headerOf(String line) {
    final clean = line
    .toLowerCase()
    .replaceAll(RegExp(r'[^a-z]+'), ' ')
    .trim();
    if (clean.isEmpty || clean.split(' ').length > 4) return null;
    for (final e in _sections.entries) {
      if (e.value.contains(clean)) return e.key;
    }
    return null;
  }

  static ParsedResume parse(String text) {
    final lines = text
        .split(RegExp(r'\r?\n'))
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
    final lower = text.toLowerCase();

    final sections = <String, List<String>>{};
    String? current;
    for (final l in lines) {
      final h = _headerOf(l);
      if (h != null) {
        current = h;
        continue;
      }
      if (current != null) sections.putIfAbsent(current, () => []).add(l);
    }

    final email = RegExp(r'[\w.+-]+@[\w-]+\.[\w.-]+').firstMatch(text)?.group(0) ?? '';
    final phone = RegExp(r'(\+?\d[\d\s\-()]{8,}\d)').firstMatch(text)?.group(0)?.trim() ?? '';

    var name = '';
    if (lines.isNotEmpty) {
      final first = lines.first;
      if (first.split(' ').length <= 4 && !first.contains(RegExp(r'[\d@]'))) {
        name = first;
      }
    }

    final all = <String>{...jobRoles.values.expand((e) => e), ...extraSkills};
    final skills = all.where((s) => hasSkill(lower, s)).map(prettySkill).toList()..sort();

    List<String> take(String key, int n) => (sections[key] ?? []).take(n).toList();

    var education = take('education', 8);
    if (education.isEmpty) {
      final deg = RegExp(r'\b(bachelor|master|phd|bsc|msc|bscs|bse|mba|university|college|degree)\b', caseSensitive: false);
      education = lines.where(deg.hasMatch).take(4).toList();
    }

    return ParsedResume(
      name: name, email: email, phone: phone, lower: lower,
      wordCount: lower.split(RegExp(r'\s+')).length,
      skills: skills, education: education,
      experience: take('experience', 12), projects: take('projects', 10),
    );
  }
}
