import 'package:flutter/material.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/animations.dart';

/// Centers content with a max width and consistent padding.
class SectionShell extends StatelessWidget {
  final String? title;
  final Widget child;
  final Color? background;
  const SectionShell({
    super.key,
    this.title,
    required this.child,
    this.background,
  });

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 600;
    return Container(
      width: double.infinity,
      color: background,
      padding: EdgeInsets.symmetric(
        horizontal: narrow ? 20 : 40,
        vertical: narrow ? 56 : 88,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title != null) ...[
                Reveal(
                  from: const Offset(-0.05, 0),
                  child: Row(
                    children: [
                      Container(width: 32, height: 3, color: AppColors.accent),
                      const SizedBox(width: 12),
                      Text(
                        title!,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
              ],
              child,
            ],
          ),
        ),
      ),
    );
  }
}
