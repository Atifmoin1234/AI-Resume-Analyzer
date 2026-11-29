 
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/job_roles.dart';
import '../core/theme.dart';
import '../providers/analysis_provider.dart';
import '../providers/history_provider.dart';
import '../providers/settings_provider.dart';
import '../services/resume_parser.dart';
import '../widgets/common.dart';
import 'result_screen.dart';

class AnalyzeScreen extends StatelessWidget {
  const AnalyzeScreen({super.key});

  Future<void> _run(BuildContext context) async {
    final p = context.read<AnalysisProvider>();
    final apiKey = context.read<SettingsProvider>().apiKey;
    final history = context.read<HistoryProvider>();
    final nav = Navigator.of(context);
    final msg = ScaffoldMessenger.of(context);

    final result = await p.analyze(apiKey);

    if (result != null) {
      await history.add(result);
      nav.push(
        MaterialPageRoute(
          builder: (_) => ResultScreen(result: result),
        ),
      );

      if (p.notice != null) {
        msg.showSnackBar(
          SnackBar(content: Text(p.notice!)),
        );
      }
    } else if (p.error != null) {
      msg.showSnackBar(
        SnackBar(
          content: Text(p.error!),
          backgroundColor: AppColors.danger,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AnalysisProvider>();
    final theme = Theme.of(context);

    return SafeArea(
      child: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            // HEADER
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF172554),
                    Color(0xFF3730A3),
                    Color(0xFF4F46E5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.navy.withValues(alpha: 0.18),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: Color(0xFFFBBF24),
                          size: 15,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'AI POWERED ANALYSIS',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Build a stronger\ncareer profile.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 27,
                                height: 1.2,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Analyze your resume and discover how well it matches your dream job.',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.78),
                                fontSize: 13,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.13),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: const Icon(
                          Icons.description_rounded,
                          color: Color(0xFFFBBF24),
                          size: 43,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Divider(color: Colors.white24),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: Color(0xFF86EFAC),
                        size: 17,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Resume insights  •  Skill matching  •  AI feedback',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // SECTION TITLE
            const Text(
              'Start your analysis',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Complete these two simple steps to get started.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.muted,
              ),
            ),

            const SizedBox(height: 20),

            // UPLOAD CARD
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeading(
                    number: '01',
                    title: 'Upload your resume',
                    subtitle: 'Choose your CV to get started',
                    icon: Icons.cloud_upload_rounded,
                  ),
                  const SizedBox(height: 18),
                  InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: p.busy ? null : p.pickFile,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 25,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: p.file == null
                            ? const Color(0xFFF5F7FF)
                            : const Color(0xFFF0FDF4),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: p.file == null
                              ? AppColors.blue.withValues(alpha: 0.35)
                              : AppColors.success,
                          width: 1.5,
                        ),
                      ),
                      child: p.file == null
                          ? Column(
                              children: [
                                Container(
                                  width: 58,
                                  height: 58,
                                  decoration: BoxDecoration(
                                    color: AppColors.blue.withValues(
                                      alpha: 0.10,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.upload_file_rounded,
                                    size: 29,
                                    color: AppColors.blue,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                const Text(
                                  'Choose your resume',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.navy,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  'Tap here to browse PDF or DOCX files',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.muted,
                                  ),
                                ),
                                const SizedBox(height: 13),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'MAXIMUM SIZE: 5 MB',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.blue,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.success.withValues(
                                      alpha: 0.12,
                                    ),
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                  child: Icon(
                                    p.file!.extension == 'pdf'
                                        ? Icons.picture_as_pdf_rounded
                                        : Icons.description_rounded,
                                    color: AppColors.success,
                                    size: 27,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.file!.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                          color: AppColors.navy,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        '${(p.file!.size / 1024).toStringAsFixed(0)} KB • Ready to analyze',
                                        style: const TextStyle(
                                          color: AppColors.success,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed:
                                      p.busy ? null : p.removeFile,
                                  icon: const Icon(Icons.close_rounded),
                                  color: AppColors.danger,
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 17),

            // JOB ROLE CARD
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeading(
                    number: '02',
                    title: 'Select target role',
                    subtitle: 'Choose the job you want to apply for',
                    icon: Icons.work_rounded,
                  ),
                  const SizedBox(height: 18),
                  DropdownButtonFormField<String>(
                    initialValue: p.role,
                    isExpanded: true,
                    hint: const Text('Choose your desired job role'),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xFFF7F8FC),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 16,
                      ),
                      prefixIcon: const Icon(
                        Icons.work_outline_rounded,
                        color: AppColors.blue,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: AppColors.border,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: AppColors.border,
                        ),
                      ),
                    ),
                    items: jobRoles.keys
                        .map(
                          (r) => DropdownMenuItem(
                            value: r,
                            child: Text(
                              r,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: p.busy ? null : p.setRole,
                  ),
                  if (p.role != null) ...[
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Icon(
                          Icons.psychology_alt_rounded,
                          size: 18,
                          color: AppColors.blue,
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Expected skills',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              color: AppColors.navy,
                            ),
                          ),
                        ),
                        Text(
                          '${jobRoles[p.role]!.length} skills',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SkillChips(
                      jobRoles[p.role]!
                          .map(ResumeParser.prettySkill)
                          .toList(),
                      bg: AppColors.blue.withValues(alpha: 0.09),
                      fg: AppColors.blue,
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ANALYZE BUTTON
            SizedBox(
              height: 58,
              child: FilledButton.icon(
                onPressed: p.canAnalyze
                    ? () => _run(context)
                    : null,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  disabledBackgroundColor: const Color(0xFFE5E7EF),
                  foregroundColor: Colors.white,
                  disabledForegroundColor: AppColors.muted,
                  elevation: p.canAnalyze ? 3 : 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: p.busy
                    ? const SizedBox(
                        width: 19,
                        height: 19,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.auto_awesome_rounded),
                label: Text(
                  p.busy ? p.statusText : 'Analyze my resume',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            const Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    size: 14,
                    color: AppColors.muted,
                  ),
                  SizedBox(width: 6),
                  Text(
                    'Your resume is processed securely',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String number;
  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: AppColors.blue.withValues(alpha: 0.09),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(
            icon,
            color: AppColors.blue,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$number  $title',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
