import 'package:flutter/material.dart';

import '../../domain/entities/portfolio.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/animations.dart';
import 'section_shell.dart';

class ExperienceSection extends StatelessWidget {
  final Portfolio portfolio;
  const ExperienceSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      title: 'Experience',
      background: AppColors.surface,
      child: Column(
        children: [
          for (final (i, e) in portfolio.experience.indexed)
            Reveal(
              delay: Duration(milliseconds: 150 * i),
              from: const Offset(-0.05, 0),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 14,
                          height: 14,
                          margin: const EdgeInsets.only(top: 4),
                          decoration: const BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        if (i != portfolio.experience.length - 1)
                          Expanded(
                            child: Container(width: 2, color: AppColors.border),
                          ),
                      ],
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 36),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              e.role,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${e.company}  ·  ${e.period}',
                              style: const TextStyle(color: AppColors.accent),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              e.location,
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 12),
                            for (final p in e.points)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Text(
                                  '•  $p',
                                  style: const TextStyle(
                                    color: AppColors.muted,
                                    height: 1.6,
                                  ),
                                ),
                              ),
                          ],
                        ),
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
