import 'package:flutter/material.dart';

import '../../domain/entities/portfolio.dart';
import '../../../../shared/theme/app_colors.dart';
import 'section_shell.dart';
import 'with_illustration.dart';

class AboutSection extends StatelessWidget {
  final Portfolio portfolio;
  const AboutSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      title: 'About',
      background: AppColors.surface,
      child: WithIllustration(
        asset: 'assets/images/about.svg',
        label: 'Devices illustration',
        imageFirst: true,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Text(
                portfolio.about,
                style: const TextStyle(
                  fontSize: 17,
                  color: AppColors.muted,
                  height: 1.8,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 18,
                  color: AppColors.accent,
                ),
                const SizedBox(width: 6),
                Text(
                  portfolio.location,
                  style: const TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
