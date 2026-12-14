import 'package:flutter/material.dart';

import '../../domain/entities/portfolio.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/animations.dart';
import '../../../../shared/widgets/equal_height_grid.dart';
import 'project_card.dart';
import 'section_shell.dart';

class ProjectsSection extends StatelessWidget {
  final Portfolio portfolio;
  const ProjectsSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      title: 'Projects',
      background: AppColors.surface,
      child: LayoutBuilder(
        builder: (context, c) {
          final cols = c.maxWidth >= 700 ? 2 : 1;
          final cardWidth = (c.maxWidth - (cols - 1) * 20) / cols;
          return EqualHeightGrid(
            columns: cols,
            children: [
              for (final (i, p) in portfolio.projects.indexed)
                SizedBox(
                  width: cardWidth,
                  child: Reveal(
                    delay: Duration(milliseconds: 120 * (i % cols)),
                    child: ProjectCard(p),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
