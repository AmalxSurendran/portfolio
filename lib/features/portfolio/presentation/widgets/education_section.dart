import 'package:flutter/material.dart';

import '../../domain/entities/portfolio.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/animations.dart';
import '../../../../shared/widgets/equal_height_grid.dart';
import 'portfolio_card.dart';
import 'section_shell.dart';

class EducationSection extends StatelessWidget {
  final Portfolio portfolio;
  const EducationSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      title: 'Education',
      child: LayoutBuilder(
        builder: (context, c) {
          final cols = c.maxWidth >= 700 ? 2 : 1;
          final cardWidth = (c.maxWidth - (cols - 1) * 20) / cols;
          return EqualHeightGrid(
            columns: cols,
            children: [
              for (final e in portfolio.education)
                SizedBox(
                  width: cardWidth,
                  child: Reveal(
                    child: PortfolioCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.school_outlined,
                            color: AppColors.accent,
                            size: 28,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            e.degree,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            e.school,
                            style: const TextStyle(color: AppColors.accent),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            e.period,
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              SizedBox(
                width: cardWidth,
                child: Reveal(
                  delay: const Duration(milliseconds: 120),
                  child: PortfolioCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.workspace_premium_outlined,
                          color: AppColors.accent,
                          size: 28,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Certifications',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        for (final c in portfolio.certifications)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Text(
                              '•  $c',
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
              ),
            ],
          );
        },
      ),
    );
  }
}
