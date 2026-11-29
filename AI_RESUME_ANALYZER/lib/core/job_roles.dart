/// Target job roles and the skills expected for each (used for matching).
const Map<String, List<String>> jobRoles = {
  'Flutter Developer': [
    'dart', 'flutter', 'provider', 'firebase', 'rest api', 'git', 'json',
    'state management', 'sqlite', 'android', 'ui/ux'
  ],
  'Frontend Developer': [
    'html', 'css', 'javascript', 'typescript', 'react', 'git',
    'responsive design', 'rest api', 'tailwind', 'figma'
  ],
  'Backend Developer': [
    'node.js', 'python', 'sql', 'rest api', 'docker', 'git', 'mongodb',
    'postgresql', 'authentication', 'microservices'
  ],
  'Data Analyst': [
    'python', 'sql', 'excel', 'power bi', 'tableau', 'pandas', 'statistics',
    'data visualization', 'numpy'
  ],
  'Data Scientist': [
    'python', 'machine learning', 'pandas', 'numpy', 'scikit-learn',
    'tensorflow', 'sql', 'statistics', 'deep learning', 'data visualization'
  ],
  'UI/UX Designer': [
    'figma', 'wireframing', 'prototyping', 'user research', 'adobe xd',
    'usability testing', 'design systems', 'html', 'css'
  ],
  'QA Engineer': [
    'manual testing', 'selenium', 'test cases', 'automation testing', 'jira',
    'postman', 'api testing', 'sql', 'git'
  ],
  'Software Engineer': [
    'java', 'python', 'c++', 'data structures', 'algorithms', 'oop', 'git',
    'sql', 'agile', 'testing', 'problem solving'
  ],
};

/// Extra skills that are detected in resumes even if not tied to a role.
const List<String> extraSkills = [
  'kotlin', 'swift', 'c#', 'linux', 'scrum', 'aws', 'azure', 'communication',
  'leadership', 'teamwork', 'php', 'laravel', 'django', 'flask',
  'spring boot', 'angular', 'vue', 'next.js', 'express', 'mysql', 'github',
  'ci/cd', 'kubernetes', 'nlp', 'opencv', 'pytorch', 'bootstrap', 'graphql',
];
