 
import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../models/analysis_result.dart';
import '../widgets/common.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});

  final AnalysisResult result;

  @override
  Widget build(BuildContext context) {
    final r = result;
    final t = Theme.of(context).textTheme;
    final color = scoreColor(r.score);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Analysis Report'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SafeArea(
        child: ResponsiveBody(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              // Premium Score Header
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF14213D),
                      Color(0xFF4338CA),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navy.withValues(alpha: 0.15),
                      blurRadius: 18,
                      offset: const Offset(0, 7),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.auto_awesome_rounded,
                            color: Color(0xFFFCA311),
                            size: 16,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'RESUME ANALYSIS',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        ScoreGauge(r.score),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  scoreLabel(r.score),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '${r.score}/100',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'Overall Resume Score',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.8),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.person_rounded,
                            color: Color(0xFFFCA311),
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  r.name.isEmpty ? 'Candidate' : r.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  r.role,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.8),
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        const Icon(
                          Icons.description_outlined,
                          color: Colors.white70,
                          size: 16,
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            r.fileName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          color: Colors.white70,
                          size: 15,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          r.dateLabel,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Overall Assessment
              _SectionHeading(
                title: 'Overall Assessment',
                subtitle: 'Your resume analysis summary',
              ),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CardTitle(
                      'Assessment Summary',
                      Icons.insights_rounded,
                      trailing: _Badge(
                        r.aiGenerated ? 'Gemini AI' : 'Rule-based',
                        r.aiGenerated ? AppColors.blue : AppColors.muted,
                      ),
                    ),
                    Text(
                      r.summary,
                      style: t.bodyMedium?.copyWith(height: 1.6),
                    ),
                    if (r.strengths.isNotEmpty) ...[
                      const SizedBox(height: 18),
                      Text(
                        'Key Strengths',
                        style: t.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...r.strengths.map(
                        (s) => _Line(
                          Icons.check_circle_rounded,
                          AppColors.success,
                          s,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Score Breakdown
              _SectionHeading(
                title: 'Score Breakdown',
                subtitle: 'Performance across different categories',
              ),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CardTitle(
                      'Category Scores',
                      Icons.bar_chart_rounded,
                    ),
                    const SizedBox(height: 12),
                    ...AnalysisResult.maxScores.entries.map((e) {
                      final v = r.breakdown[e.key] ?? 0;
                      final progress = e.value > 0
                          ? (v / e.value).clamp(0.0, 1.0)
                          : 0.0;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    e.key,
                                    style: t.bodyMedium?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Text(
                                  '$v / ${e.value}',
                                  style: t.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.blue,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 9),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 9,
                                backgroundColor: AppColors.background,
                                color: AppColors.blue,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Skills Analysis
              _SectionHeading(
                title: 'Skills Analysis',
                subtitle: 'Required skills found and missing',
              ),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CardTitle(
                      'Matched Skills (${r.matchedSkills.length})',
                      Icons.verified_rounded,
                    ),
                    const SizedBox(height: 10),
                    r.matchedSkills.isEmpty
                        ? Text(
                            'No required skills found.',
                            style: t.bodySmall,
                          )
                        : SkillChips(
                            r.matchedSkills,
                            bg: AppColors.success.withValues(alpha: 0.12),
                            fg: const Color(0xFF15803D),
                          ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CardTitle(
                      'Missing Skills (${r.missingSkills.length})',
                      Icons.warning_amber_rounded,
                    ),
                    const SizedBox(height: 10),
                    r.missingSkills.isEmpty
                        ? Text(
                            'Great, nothing missing for this role.',
                            style: t.bodySmall,
                          )
                        : SkillChips(
                            r.missingSkills,
                            bg: AppColors.orange.withValues(alpha: 0.12),
                            fg: const Color(0xFF8A5300),
                          ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Improvement Suggestions
              _SectionHeading(
                title: 'Improvement Plan',
                subtitle: 'Suggestions to strengthen your resume',
              ),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CardTitle(
                      'Improvement Suggestions',
                      Icons.lightbulb_rounded,
                    ),
                    const SizedBox(height: 12),
                    ...r.suggestions.map(
                      (s) => _Line(
                        Icons.arrow_circle_right_rounded,
                        AppColors.blue,
                        s,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Resume Details
              _SectionHeading(
                title: 'Resume Details',
                subtitle: 'Information extracted from your resume',
              ),
              const SizedBox(height: 12),
              _Extracted(
                'Education',
                Icons.school_rounded,
                r.education,
              ),
              const SizedBox(height: 14),
              _Extracted(
                'Experience',
                Icons.business_center_rounded,
                r.experience,
              ),
              const SizedBox(height: 14),
              _Extracted(
                'Projects',
                Icons.code_rounded,
                r.projects,
              ),
              const SizedBox(height: 14),

              // Detected Skills
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CardTitle(
                      'All Detected Skills (${r.detectedSkills.length})',
                      Icons.psychology_rounded,
                    ),
                    const SizedBox(height: 12),
                    r.detectedSkills.isEmpty
                        ? Text(
                            'None detected.',
                            style: t.bodySmall,
                          )
                        : SkillChips(
                            r.detectedSkills,
                            bg: AppColors.blue.withValues(alpha: 0.12),
                            fg: AppColors.blue,
                          ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: t.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: t.bodySmall?.copyWith(
            color: AppColors.muted,
          ),
        ),
      ],
    );
  }
}

class _Extracted extends StatelessWidget {
  const _Extracted(this.title, this.icon, this.items);

  final String title;
  final IconData icon;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardTitle(title, icon),
          const SizedBox(height: 10),
          if (items.isEmpty)
            Text(
              'Not detected. Make sure your resume has a "$title" heading.',
              style: t.bodySmall?.copyWith(
                color: AppColors.muted,
                height: 1.5,
              ),
            )
          else
            ...items.map(
              (s) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.circle,
                      size: 7,
                      color: AppColors.blue,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        s,
                        style: t.bodyMedium?.copyWith(height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.icon, this.color, this.text);

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.5,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.text, this.color);

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
