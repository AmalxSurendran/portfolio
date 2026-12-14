import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../domain/entities/portfolio.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/animations.dart';
import 'section_shell.dart';

class HeroSection extends StatelessWidget {
  final Portfolio portfolio;
  final VoidCallback onContact;
  final VoidCallback onWork;
  const HeroSection({
    super.key,
    required this.portfolio,
    required this.onContact,
    required this.onWork,
  });

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 800;
    final align = narrow ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = narrow ? TextAlign.center : TextAlign.start;

    Widget stagger(int i, Widget child) => Reveal(
      delay: Duration(milliseconds: 120 * i),
      child: child,
    );

    final illustration = Reveal(
      delay: const Duration(milliseconds: 300),
      from: const Offset(0.1, 0),
      child: Floating(
        child: SvgPicture.asset(
          'assets/images/hero.svg',
          width: narrow ? 300 : 460,
          semanticsLabel: 'Developer workspace illustration',
        ),
      ),
    );

    final text = Column(
      crossAxisAlignment: align,
      children: [
        stagger(
          0,
          const Text(
            "Hi there, I'm",
            style: TextStyle(
              color: AppColors.accent,
              fontSize: 18,
              letterSpacing: 1,
            ),
          ),
        ),
        const SizedBox(height: 8),
        stagger(
          1,
          ShaderMask(
            shaderCallback: (r) => const LinearGradient(
              colors: [AppColors.text, AppColors.accent, AppColors.indigo],
            ).createShader(r),
            child: Text(
              portfolio.name,
              textAlign: textAlign,
              style: TextStyle(
                fontSize: narrow ? 40 : 60,
                fontWeight: FontWeight.w800,
                height: 1.1,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        stagger(
          2,
          SizedBox(
            height: narrow ? 32 : 40,
            child: Typewriter(
              words: portfolio.roles,
              cursorColor: AppColors.accent,
              style: TextStyle(
                fontSize: narrow ? 22 : 28,
                color: AppColors.muted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        stagger(
          3,
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              portfolio.tagline,
              textAlign: textAlign,
              style: const TextStyle(
                fontSize: 17,
                color: AppColors.muted,
                height: 1.6,
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        stagger(
          4,
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              HoverScale(
                scale: 1.05,
                child: FilledButton(
                  onPressed: onWork,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.bg,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 20,
                    ),
                  ),
                  child: const Text(
                    'View my work',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              HoverScale(
                scale: 1.05,
                child: OutlinedButton(
                  onPressed: onContact,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.text,
                    side: const BorderSide(color: AppColors.border),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 20,
                    ),
                  ),
                  child: const Text('Get in touch'),
                ),
              ),
            ],
          ),
        ),
      ],
    );

    return Stack(
      children: [
        const Positioned.fill(
          child: AnimatedBlobs(
            colors: [AppColors.accent, AppColors.indigo, AppColors.yellow],
          ),
        ),
        SectionShell(
          child: SizedBox(
            width: double.infinity,
            child: narrow
                ? Column(
                    children: [illustration, const SizedBox(height: 24), text],
                  )
                : Row(
                    children: [
                      Expanded(child: text),
                      const SizedBox(width: 32),
                      illustration,
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
