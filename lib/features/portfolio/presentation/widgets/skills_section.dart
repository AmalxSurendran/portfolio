import 'package:flutter/material.dart';

import '../../domain/entities/portfolio.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/animations.dart';
import '../../../../shared/widgets/equal_height_grid.dart';
import 'portfolio_card.dart';
import 'section_shell.dart';
import 'skill_tag.dart';

const _skillIcons = [
  Icons.code_rounded,
  Icons.layers_outlined,
  Icons.build_outlined,
];

class SkillsSection extends StatelessWidget {
  final Portfolio portfolio;
  const SkillsSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      title: 'Skills',
      child: LayoutBuilder(
        builder: (context, c) {
          final cols = c.maxWidth >= 800 ? 3 : (c.maxWidth >= 520 ? 2 : 1);
          final cardWidth = (c.maxWidth - (cols - 1) * 20) / cols;
          return EqualHeightGrid(
            columns: cols,
            children: [
              for (final (i, entry) in portfolio.skills.entries.indexed)
                SizedBox(
                  width: cardWidth,
                  child: Reveal(
                    delay: Duration(milliseconds: 120 * i),
                    child: PortfolioCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                _skillIcons[i % _skillIcons.length],
                                color: AppColors.accent,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                entry.key,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final s in entry.value)
                                HoverScale(child: SkillTag(s)),
                            ],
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
