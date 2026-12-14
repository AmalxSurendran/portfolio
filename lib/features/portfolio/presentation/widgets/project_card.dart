import 'package:flutter/material.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/utils/open_url.dart';
import '../../domain/entities/project.dart';
import 'portfolio_card.dart';
import 'skill_tag.dart';

class ProjectCard extends StatefulWidget {
  final Project project;
  const ProjectCard(this.project, {super.key});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: p.link != null ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        onTap: p.link != null ? () => openUrl(p.link!) : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
          child: PortfolioCard(
            highlighted: _hover,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.folder_open_outlined,
                      color: AppColors.accent,
                      size: 28,
                    ),
                    const Spacer(),
                    if (p.link != null)
                      const Icon(
                        Icons.open_in_new,
                        color: AppColors.muted,
                        size: 20,
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  p.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  p.description,
                  style: const TextStyle(color: AppColors.muted, height: 1.6),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final t in p.tags) SkillTag(t)],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
