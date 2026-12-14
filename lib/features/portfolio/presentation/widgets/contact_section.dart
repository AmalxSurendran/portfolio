import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../domain/entities/portfolio.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/animations.dart';
import '../../../../shared/utils/open_url.dart';
import 'section_shell.dart';
import 'with_illustration.dart';

class ContactSection extends StatelessWidget {
  final Portfolio portfolio;
  const ContactSection({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      title: 'Contact',
      child: WithIllustration(
        asset: 'assets/images/contact.svg',
        label: 'Paper plane and envelope illustration',
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Let's work together",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            const Text(
              "I'm open to new opportunities and collaborations. My inbox is always open.",
              style: TextStyle(
                fontSize: 17,
                color: AppColors.muted,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 28),
            HoverScale(
              scale: 1.04,
              child: FilledButton.icon(
                onPressed: () => openUrl('mailto:${portfolio.email}'),
                icon: const Icon(Icons.mail_outline),
                label: Text(portfolio.email),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.bg,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final s in portfolio.socials)
                  HoverScale(
                    scale: 1.06,
                    child: OutlinedButton.icon(
                      onPressed: () => openUrl(s.url),
                      icon: SvgPicture.asset(
                        s.icon,
                        width: 18,
                        height: 18,
                        colorFilter: const ColorFilter.mode(
                          AppColors.text,
                          BlendMode.srcIn,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.text,
                        side: const BorderSide(color: AppColors.border),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                      ),
                      label: Text(s.label),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
